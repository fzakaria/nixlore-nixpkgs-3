From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Thu, 23 Nov 2023 10:31:12 +0000
Message-ID: <24288.c1824152861@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-1824152861
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some boxes can be checked (✅ done, 🙅 module removed, ❓ option doesn't seem to exist anymore):
- `basicAuth` ✅
- `services.almir.director_password` 🙅
- `services.btsync.httpPass` 🙅
- `services.buildbot-worker.workerPass` ✅
- `services.cassandra.keyStorePassword` ❓
- `services.cassandra.trustStorePassword` ❓
- `services.cfdyndns.apikey` ✅
- `services.coturn.cli-password` ✅ (can be stored as a hash)
- `services.coturn.static-auth-secret` ✅
- `services.crowd.openidPassword` ✅
- `services.dd-agent.api_key` ✅ (now `services.datadog-agent.apiKeyFile`)
- `services.ddclient.password` ✅
- `services.frab.secretKeyBas` 🙅
- `services.grafana.database.password` ✅ (grafana-specific alternative pointed in option's doc)
- `services.grafana.security.adminPassword` ✅ (grafana-specific alternative pointed in option's doc)
- `services.grafana.security.secretKey` ✅ (grafana-specific alternative pointed in option's doc)
- `services.httpd.extraSubservices.*` ❓ (maybe I'm missing something)
- `services.panamax.secretKey` 🙅
- `services.prometheus.*.consul_sd_config.password` ✅ (now `services.prometheus.scrapeConfigs.*.consul_sd_configs.*.basic_auth.password_file`)
- `services.prometheus.*.scrape_config.basic_auth.password` ✅ (now `services.prometheus.scrapeConfigs.*.consul_sd_configs.*.basic_auth.password_file`)
- `services.redis.requirePass` ✅ (now `services.redis.servers.<name>.requirePassFile`)
- `services.tor.torsocks.socks5Password` ✅ (although it should maybe first be better documented that using `systemd.services.tor.serviceConfig.EnvironmentFile` is possible)
- `services.tt-rss.database.password` ✅
- `services.wakeonlan.interfaces.*.password` 🙅

Maybe some unsecure options appeared in new modules since then!
