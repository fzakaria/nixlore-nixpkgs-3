From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide options for storing secrets outside the Nix store
Date: Fri, 24 Mar 2017 13:43:55 +0000
Message-ID: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Introduction

Dear module authors and maintainers,

We currently have many modules that force users to store their secrets in the world-readble Nix store. This is bad for security. We should give users the option of specifying their secrets in individual files which can be stored outside the Nix store with suitable ownership and permissions. Users could then also use `nixops` to [manage their secret files](https://nixos.org/nixops/manual/#idm140737318306400).

There's still the convenient but unsafe option of storing the secret file in the Nix store using `pkgs.writeTextFile`. If https://github.com/NixOS/nix/issues/8 gets resolved these files can be encrypted / made private. Also see: https://github.com/NixOS/rfcs/pull/5.

## Proposal

The list below contains all the options that force a secret being stored in the Nix store. I propose the following:

1. Each option should get a warning in the documentation of the form: "Warning: this secret is stored in the world-readable Nix store!"

2. Each option should get an alternative `passwordFile` option.

3. For backwards compatibility the `passwordFile` option should get a default based on the `password` option:
```nix
{ config = {
    passwordFile = mkDefault (toString (pkgs.writeTextFile {
      name = "password-file";
      text = cfg.password;
    }));
  };
}
```
4. Some upstream programs don't support setting a password using a file. In that case an issue should be created in the upstream issue-tracker asking for that feature. (See https://github.com/namecoin/namecoin-core/issues/148 for example). A URL to the issue should be placed in the list below and in the documentation of the `password` option so that it's easier to track when it gets resolved.

5. If after some time (lets use September 2017 for now) the upstream developers have not provided the feature to specify the password by file, the NixOS module should be changed such that the config file that contains the password is written to `/run` before the service starts up. So something like the following:
```nix
{
  systemd.services.my-service = {  
    preStart = ''
      cat > /run/my-service/config << EOF
      ...
      password = $(cat "${cfg.passwordFile}")
      ...
      EOF
    '';
    script = "${pkgs.myService}/bin/my-service --config=/run/my-service/config";
  };
}
```
6. Lets use this issue for planning and to track progress. Please mention in the comments if you have provided a `passwordFile` option for one of the options below. Then I check the box to indicate it has been resolved. See PR https://github.com/NixOS/nixpkgs/pull/24146 for reference.

7. If we make sure the new options are backwards compatible we could consider cherry-picking them onto `release-17.03` making sure users get these security fixes ASAP.

## Secret options

- [x] `basicAuth`
[nixos/modules/services/web-servers/nginx/vhost-options.nix#L118](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/vhost-options.nix#L118)
@globin

- [x] `networking.defaultMailServer.authPass`
[nixos/modules/programs/ssmtp.nix#L92](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssmtp.nix#L92)
PR: https://github.com/NixOS/nixpkgs/pull/24331

- [x] `networking.wireless.networks.*.psk`
[nixos/modules/services/networking/wpa_supplicant.nix#L49](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wpa_supplicant.nix#L49)
@edolstra

- [x] `security.duosec.skey`
[nixos/modules/security/duosec.nix#L59](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/duosec.nix#L59)
@thoughtpolice

- [x] ~~`services.aiccu.password`~~
~~[nixos/modules/services/networking/aiccu.nix#L48](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/aiccu.nix#L48)~~
@edwtjo mentions: [SixXS is closing down its IPv6 tunnel in June](https://www.sixxs.net/news/2017/#sunsettingsixxs20170606-201703) so it doesn't seem worth the effort to create a patch for aiccu to support password files. Lets just remove the service in 0606.

- [ ] `services.almir.director_password`
[nixos/modules/services/backup/almir.nix#L129](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/almir.nix#L129)
@domenkozar

- [ ] `services.bacula-dir.password`
[nixos/modules/services/backup/bacula.nix#L313](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/bacula.nix#L313)
@domenkozar
[Feature request for a PasswordFile parameter](http://bugs.bacula.org/view.php?id=2275)

- [ ] `services.bacula-[fd|sd].director.*.password`
[nixos/modules/services/backup/bacula.nix#L114](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/bacula.nix#L114)
@domenkozar
See the feature request above.

- [x] `services.bepasty.servers.*.secretKey`
[nixos/modules/services/misc/bepasty.nix#L72](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/bepasty.nix#L72)
@makefu
PR: https://github.com/NixOS/nixpkgs/pull/24755

- [ ] `services.btsync.httpPass`
[nixos/modules/services/networking/btsync.nix#L175](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/btsync.nix#L175)
@thoughtpolice

- [x] `services.buildbot-worker.workerPass`
[nixos/modules/services/continuous-integration/buildbot/worker.nix#L56](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/buildbot/worker.nix#L56)
@nand0p

- [x] `services.cadvisor.storageDriverPassword`
[nixos/modules/services/monitoring/cadvisor.nix#L54](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/cadvisor.nix#L54)
@offlinehacker
PR: https://github.com/NixOS/nixpkgs/pull/24341

- [ ] `services.cassandra.keyStorePassword`
[nixos/modules/services/databases/cassandra.nix#L236](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/cassandra.nix#L236)
@cransom
See: https://issues.apache.org/jira/browse/CASSANDRA-13428

- [ ] `services.cassandra.trustStorePassword`
[nixos/modules/services/databases/cassandra.nix#L241](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/cassandra.nix#L241)
@cransom
See: https://issues.apache.org/jira/browse/CASSANDRA-13428

- [ ] `services.cgminer.pools.*.password`
[nixos/modules/services/misc/cgminer.nix#L60](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/cgminer.nix#L60)
@offlinehacker

- [ ] `services.cjdns.authorizedPasswords`
[nixos/modules/services/networking/cjdns.nix#L103](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/cjdns.nix#L103)
@ehmry

- [x] `services.cfdyndns.apikey`
[nixos/modules/services/misc/cfdyndns.nix#L20](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/cfdyndns.nix#L20)
@colemickens

- [x] `services.coturn.cli-password`
[nixos/modules/services/networking/coturn.nix#L249](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/coturn.nix#L249)
@Ralith

- [x] `services.coturn.static-auth-secret`
[nixos/modules/services/networking/coturn.nix#L174](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/coturn.nix#L174)
@Ralith

- [ ] `services.cpuminer-cryptonight.pass`
[nixos/modules/services/misc/cpuminer-cryptonight.nix#L38](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/cpuminer-cryptonight.nix#L38)
@ehmry

- [x] `services.crowd.openidPassword`
[nixos/modules/services/web-apps/atlassian/crowd.nix#L53](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/atlassian/crowd.nix#L53)
@fpletz @globin

- [x] `services.dd-agent.api_key`
[nixos/modules/services/monitoring/dd-agent.nix#L112](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/dd-agent.nix#L112)
@shlevy

- [ ] `services.ddclient.password`
[nixos/modules/services/networking/ddclient.nix#L47](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ddclient.nix#L47)
@rbvermaa

- [ ] `services.factorio.game-password`
[nixos/modules/services/games/factorio.nix#L144](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/games/factorio.nix#L144)
@elitak

- [ ] `services.factorio.password`
[nixos/modules/services/games/factorio.nix#L130](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/games/factorio.nix#L130)
@elitak

- [ ] `services.frab.secretKeyBas`
[nixos/modules/services/web-apps/frab.nix#L118](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/frab.nix#L118)
@fpletz

- [ ] `services.gammu-smsd.backend.sql.password`
[nixos/modules/services/misc/gammu-smsd.nix#L192](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gammu-smsd.nix#L192)
@zohl

- [x] `services.gitlab.databasePassword`
[nixos/modules/services/misc/gitlab.nix#L203](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitlab.nix#L203)
@fpletz  @offlinehacker
PR: #31358

- [x] `services.gitlab.secrets.secret`
[nixos/modules/services/misc/gitlab.nix#L326](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitlab.nix#L326)
@fpletz @offlinehacker
PR: #31358

- [x] `services.gitlab.smtp.password`
[nixos/modules/services/misc/gitlab.nix#L295](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitlab.nix#L295)
@fpletz @offlinehacker

- [x] `services.gogs.database.password`
[nixos/modules/services/misc/gogs.nix#L102](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gogs.nix#L102)
@schneefux
PR: https://github.com/NixOS/nixpkgs/pull/25116

- [x] `services.grafana.database.password`
[nixos/modules/services/monitoring/grafana.nix#L137](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/grafana.nix#L137)
@offlinehacker

- [x] `services.grafana.security.adminPassword`
[nixos/modules/services/monitoring/grafana.nix#L157](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/grafana.nix#L157)
@offlinehacker

- [x] `services.grafana.security.secretKey`
[nixos/modules/services/monitoring/grafana.nix#L163](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/grafana.nix#L163)
@offlinehacker

- [ ] `services.graylog.passwordSecret`
[nixos/modules/services/logging/graylog.nix#L68](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/logging/graylog.nix#L68)
@fadenb

- [ ] `services.graylog.rootPasswordSha2`
[nixos/modules/services/logging/graylog.nix#L82](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/logging/graylog.nix#L82)
@fadenb

- [ ] `services.hologram-server.ldapBindPassword`
[nixos/modules/services/security/hologram-server.nix#L68](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/hologram-server.nix#L68)
@nand0p

- [x] `services.hostapd.wpaPassphrase`
[nixos/modules/services/networking/hostapd.nix#L124](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/hostapd.nix#L124)

- [x] `services.httpd.extraSubservices..."limesurvey"...adminPassword`
[nixos/modules/services/web-servers/apache-httpd/limesurvey.nix#L143](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix#L143)
@offlinehacker

- [x] `services.httpd.extraSubservices..."limesurvey"...dbPassword`
[nixos/modules/services/web-servers/apache-httpd/limesurvey.nix#L131](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix#L131)
@offlinehacker

- [x] `services.httpd.extraSubservices..."mediawiki"...dbPassword`
[nixos/modules/services/web-servers/apache-httpd/mediawiki.nix#L207](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix#L207)
@shlevy @ip1981

- [x] `services.httpd.extraSubservices..."owncloud"...adminPassword`
[nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L403](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L403)
@matejc

- [x] `services.httpd.extraSubservices..."owncloud"...dbPassword`
[nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L429](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L429)
@matejc

- [x] `services.httpd.extraSubservices..."owncloud"...SMTPPass`
[nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L527](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/owncloud.nix#L527)
@matejc

- [x] `services.httpd.extraSubservices..."wordpress"...dbPassword`
[nixos/modules/services/web-servers/apache-httpd/wordpress.nix#L138](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/wordpress.nix#L138)
@qknight
PR: https://github.com/NixOS/nixpkgs/pull/24146

- [ ] `services.i2pd.proto.http.pass`
[nixos/modules/services/networking/i2pd.nix#L351](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/i2pd.nix#L351)
@edwtjo

- [ ] `services.icecast.admin.password`
[nixos/modules/services/audio/icecast.nix#L62](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/icecast.nix#L62)
@k0ral

- [x] `services.longview.mysqlPassword`
[nixos/modules/services/monitoring/longview.nix#L78](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/longview.nix#L78)
@rvl
PR: https://github.com/NixOS/nixpkgs/pull/24366

- [x] `services.matrix-synapse.macaroon_secret_key`
[nixos/modules/services/misc/matrix-synapse.nix#L545](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/matrix-synapse.nix#L545)
@roblabla

- [x] `services.matrix-synapse.registration_shared_secret`
[nixos/modules/services/misc/matrix-synapse.nix#L453](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/matrix-synapse.nix#L453)
@roblabla

- [x] `services.matrix-synapse.turn_shared_secret`
[nixos/modules/services/misc/matrix-synapse.nix#L434](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/matrix-synapse.nix#L434)
@roblabla

- [x] `services.matrix-synapse.recaptcha_private_key`
[nixos/modules/services/misc/matrix-synapse.nix#L404](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/matrix-synapse.nix#L404)
@roblabla

- [ ] `services.mattermost.localDatabasePassword`
[nixos/modules/services/web-apps/mattermost.nix#L108](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/mattermost.nix#L108)
@fpletz

- [x] `services.murmur.password`
[nixos/modules/services/networking/murmur.nix#L105](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/murmur.nix#L105)
@thoughtpolice

- [ ] `services.mysql.replication.masterPassword`
[nixos/modules/services/databases/mysql.nix#L149](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/mysql.nix#L149)
@edolstra

- [ ] `services.namecoind.rpc.password`
[nixos/modules/services/networking/namecoind.nix#L90](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/namecoind.nix#L90)
@rnhmjoj
See: https://github.com/namecoin/namecoin-core/issues/148

- [ ] `services.nntp-proxy.upstreamPassword`
[nixos/modules/services/networking/nntp-proxy.nix#L99](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/nntp-proxy.nix#L99)
@fadenb

- [ ] `services.oauth2_proxy.cookie.secret`
[nixos/modules/services/security/oauth2_proxy.nix#L371](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/oauth2_proxy.nix#L371)
@jml

- [ ] `services.panamax.secretKey`
[nixos/modules/services/cluster/panamax.nix#L63](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/panamax.nix#L63)
@matejc

- [x] `services.prometheus.*.consul_sd_config.password`
[nixos/modules/services/monitoring/prometheus/default.nix#L243](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/default.nix#L243)
@fpletz @doshitan

- [ ] `services.prometheus.*.scrape_config.basic_auth.password`
[nixos/modules/services/monitoring/prometheus/default.nix#L128](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/default.nix#L128)
@fpletz @doshitan

- [ ] `services.prometheus.unifiExporter.unifiPassword`
[nixos/modules/services/monitoring/prometheus/unifi-exporter.nix#L45](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/unifi-exporter.nix#L45)
@fpletz @doshitan

- [x] `services.redis.requirePass`
[nixos/modules/services/databases/redis.nix#L160](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/redis.nix#L160)
@offlinehacker

- [x] `services.redmine.databasePassword`
[nixos/modules/services/misc/redmine.nix#L103](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/redmine.nix#L103)
@domenkozar

- [ ] `services.redsocks.redsocks.password`
[nixos/modules/services/networking/redsocks.nix#L109](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/redsocks.nix#L109)
@Ekleog

- [ ] `services.rippleDataApi.couchdb.pass`
[nixos/modules/services/misc/ripple-data-api.nix#L109](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ripple-data-api.nix#L109)
@offlinehacker

- [ ] `services.rippled.ports.*.password`
[nixos/modules/services/misc/rippled.nix#L114](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/rippled.nix#L114)
@ehmry

- [ ] `services.selfoss.database.password`
[nixos/modules/services/web-apps/selfoss.nix#L89](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/selfoss.nix#L89)
@regnat

- [ ] `services.terraria..password`
[nixos/modules/services/games/terraria.nix#L50](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/games/terraria.nix#L50)
@pshendry @garbas

- [ ] `services.tor.torsocks.socks5Password`
[nixos/modules/services/security/torsocks.nix#L89](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/torsocks.nix#L89)
@thoughtpolice

- [x] `services.tt-rss.database.password`
[nixos/modules/services/web-apps/tt-rss.nix#L163](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L163)
@zohl

- [x] `services.tt-rss.email.password`
[nixos/modules/services/web-apps/tt-rss.nix#L291](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix#L291)
@zohl

- [ ] `services.wakeonlan.interfaces.*.password`
[nixos/modules/services/networking/wakeonlan.nix#L32](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wakeonlan.nix#L32)

- [ ] `services.yandex-disk.password`
[nixos/modules/services/network-filesystems/yandex-disk.nix#L38](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/yandex-disk.nix#L38)
@grwlf @7c6f434c

- [x] `services.zabbixServer.dbPassword`
[nixos/modules/services/monitoring/zabbix-server.nix#L66](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/zabbix-server.nix#L66)
@robberer

This list was compiled by running the following in `<nixpkgs>` and manually inspecting and processing the result:
```bash
find . -type f -exec grep --color -nH -i -E -e '(secret|pass|key)' {} +`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24288
