From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Mon, 30 Sep 2019 21:30:24 +0000
Message-ID: <69342.c536761406@nixpkgs.nixlore.dev>
In-Reply-To: <69342@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#issuecomment-536761406
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiwi when I switch to beta, phpfpm-matomo does not start due to a failure in `matomo-setup-update`. Do you know hat's going on there? Didn't you have a fix for a similar error?

From `journalctl -rb`, i.e. in reverse order:
```
systemd[1]: phpfpm-matomo.service: Job phpfpm-matomo.service/start failed with result 'dependency'.
systemd[1]: Dependency failed for PHP FastCGI Process Manager service for pool matomo.
systemd[1]: Failed to start matomo-setup-update.service.
systemd[1]: matomo-setup-update.service: Failed with result 'exit-code'.
systemd[1]: matomo-setup-update.service: Main process exited, code=exited, status=1/FAILURE
y7mdimnxb23bqdj3j4y2qaffxl1zbj28-unit-script-matomo-setup-update-start[10730]:                                                                                                                                                        
y7mdimnxb23bqdj3j4y2qaffxl1zbj28-unit-script-matomo-setup-update-start[10730]:   The directory "/nix/store/1xszg1fcqsabzj1sk2clc8my7acbmnis-matomo-beta-3.12.0-b4/share/tmp/cache/tracker/" does not exist and could not be created.
y7mdimnxb23bqdj3j4y2qaffxl1zbj28-unit-script-matomo-setup-update-start[10730]:   [InvalidArgumentException]
y7mdimnxb23bqdj3j4y2qaffxl1zbj28-unit-script-matomo-setup-update-start[10730]:                                                                                                                                                        
y7mdimnxb23bqdj3j4y2qaffxl1zbj28-unit-script-matomo-setup-update-start[10730]: The directory "/nix/store/1xszg1fcqsabzj1sk2clc8my7acbmnis-matomo-beta-3.12.0-b4/share/tmp/cache/tracker/" does not exist and could not be created.
systemd[1]: Starting matomo-setup-update.service...
```
