From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Mon, 20 Jul 2026 15:29:05 +0000
Message-ID: <24288.c5024009774@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-5024009774
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 2026 audit: which modules still force secrets into the store

I ran a fresh sweep of `nixos/modules` to see how far this tracking issue has come since 2017. Snapshot at nixpkgs `141f212` (2026-07-20).

**Method:** grep for every option that declares or points at a real secret (password, passphrase, token, api key, private key, credential, `environmentFile`), then hand verified the ambiguous tail to drop false positives (boolean toggles like `wheelNeedsPassword`, hashes like `passwordHMAC`) and to catch file based options a regex misses. Counting is per module file, so multi file services count once per file.

**Result:**

* **445** modules handle a real secret.
* **413 (93%)** already offer a secure path: a `*File` / `*Path` option (252), a systemd `EnvironmentFile` (145), or systemd `LoadCredential` (106). Categories overlap.
* **32 (7%)** still have **no secure NixOS option at all** and bake the plaintext secret into the world readable `/nix/store`.

The good news is that the original proposal here (add a `passwordFile` style option) is now the norm. What remains is the long tail below. Each item lists the leaking option and how the value reaches the store. Fixing one means adding a `*File` option, an `EnvironmentFile`, or a `LoadCredential`, and reading the secret at runtime.

#### Remaining offenders

- [ ] `services/audio/hqplayerd.nix` `auth.password`: interpolated into the preStart script
- [ ] `services/audio/icecast.nix` `admin.password`: written into `icecast.xml` via `writeText`
- [ ] `services/databases/mysql.nix` `replication.masterPassword`, `galeraCluster.clusterPassword`: baked into postStart SQL
- [ ] `services/development/blackfire.nix` `settings.server-token`: written into the config via `toINI`
- [ ] `services/games/terraria.nix` `password`: passed as a `-password` CLI flag in `ExecStart`
- [ ] `services/home-automation/deye-dummycloud.nix` `mqttPassword`: placed in `Environment=MQTT_PASSWORD`
- [ ] `services/home-automation/ebusd.nix` `mqtt.password`: passed as `--mqttpass` in `ExecStart`
- [ ] `services/logging/graylog.nix` `passwordSecret`: written into `graylog.conf` via `writeText`
- [ ] `services/misc/docker-registry.nix` `redisPassword`: merged into the registry config JSON via `writeText`
- [ ] `services/misc/gammu-smsd.nix` `backend.sql.password`, `device.pin`: written into `gammu-smsd.conf` in preStart
- [ ] `services/misc/rkvm.nix` `server/client.settings.password`: written into the generated TOML via `toml.generate`
- [ ] `services/misc/zoneminder.nix` `database.password`: written as `ZM_DB_PASS` into a defaults config via `writeText`
- [x] `services/monitoring/grafana.nix` `settings.security.admin_password`, `database.password`, `secret_key`, `smtp.password`: inlined into `config.ini`. The dedicated `*File` options were removed in favour of Grafana's own `$__file{}` provider, so the NixOS options themselves still leak (see note)
- [ ] `services/monitoring/kapacitor.nix` `defaultDatabase.password`, `alerta.token`: written into `kapacitord.conf`
- [ ] `services/monitoring/prometheus/exporters/artifactory.nix` `artiPassword`, `artiAccessToken`: placed in `Environment=`
- [ ] `services/monitoring/prometheus/exporters/klipper.nix` `moonrakerApiKey`: interpolated into `ExecStart`
- [ ] `services/monitoring/prometheus/exporters/pihole.nix` `apiToken`, `password`: interpolated into `ExecStart`
- [ ] `services/network-filesystems/yandex-disk.nix` `password`: description already warns it is world readable
- [ ] `services/networking/cjdns.nix` `authorizedPasswords`, `connectTo.*.password`: embedded in the `cjdroute` JSON in the systemd script
- [ ] `services/networking/cntlm.nix` `password`: inlined as `Password` into `cntlm.conf`
- [ ] `services/networking/namecoind.nix` `rpc.password`: inlined as `rpcpassword=` into `namecoin.conf`
- [ ] `services/networking/nntp-proxy.nix` `upstreamPassword`: written into `nntp-proxy.conf`
- [ ] `services/networking/redsocks.nix` `redsocks.*.password`: description already warns it is world readable
- [ ] `services/networking/strongswan-swanctl/swanctl-params.nix` `secrets.*.secret`: inline values rendered into `swanctl.conf`. Only escape is swanctl's own `include` directive (see note)
- [ ] `services/networking/umurmur.nix` `settings.password`: inlined into the generated `umurmur.conf`
- [ ] `services/networking/znc/options.nix` `confOptions.networks.*.password`: rendered into the ZNC config via `writeText`
- [ ] `services/security/hologram-server.nix` `ldapBindPassword`: serialized into `hologram-server.json` via `writeText`
- [ ] `services/torrent/bitmagnet.nix` `settings.postgres.password`, `tmdb.api_key`: written to `config.yml` via `environment.etc`
- [ ] `services/web-apps/flarum.nix` `initialAdminPassword`, `database.password`: baked into `config.json` via `writeText`
- [ ] `services/web-apps/icingaweb2/module-monitoring.nix` `transports.*.password`: written into `commandtransports.ini` when `mutableTransports = false`
- [ ] `services/web-apps/kasmweb/default.nix` `defaultAdminPassword`, `redisPassword`, tokens: substituted into a store script via `replaceVarsWith`
- [ ] `services/web-apps/selfoss.nix` `database.password`: written into `selfoss-config.ini` via `writeText`

**Note on the two marked cases:** `grafana` and `strongswan-swanctl` do have an upstream application level file mechanism (Grafana's `$__file{}` provider, swanctl's `include`), but the NixOS options as declared still put the value in the store, so they are listed here.

**Caveats:** the count is a per file heuristic plus manual verification, not exhaustive. Modules that only accept user supplied secrets through a freeform `settings` blob with no dedicated option are not counted, so 445 is a floor. Happy to share the full per module classification of all 445 if useful, or to open PRs for any of the above.

This audit was assisted by Claude Opus 4.8.
