From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Thu, 12 Jan 2017 15:41:20 +0000
Message-ID: <16027.c272196417@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-272196417
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RemainAfterExit` is required in setup service, so it won't be started on every activation, only when service changed.

Btw, really nice log output!
```
-- Logs begin at Thu 2016-09-01 10:06:58 UTC, end at Thu 2017-01-12 15:33:20 UTC. --
Jan 12 15:32:50 jolly.roger systemd[1]: Starting GeoIP Updater Setup...
Jan 12 15:32:50 jolly.roger systemd[1]: Started GeoIP Updater Setup.
Jan 12 15:32:50 jolly.roger geoip-updater[11112]: Option --skip-existing is set: not updating existing databases
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Server is reachable (try 1)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Starting update of GeoIP databases in /var/lib/geoip-databases
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Skipping existing file: /var/lib/geoip-databases/GeoLite2-Country.mmdb
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoIPASNum.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoIPASNumv6.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoIP.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoIPv6.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoLite2-City.mmdb (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoLiteCity.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Removed GeoLiteCityv6.dat (not listed in services.geoip-updater.databases)
Jan 12 15:32:51 jolly.roger geoip-updater[11112]: Completed GeoIP database update in /var/lib/geoip-databases
```
