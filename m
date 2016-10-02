From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nextcloud-news-updater: init at 9.0.2
Date: Sun, 02 Oct 2016 10:33:29 +0000
Message-ID: <19155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19155
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the Python updater for the Nextcloud RSS reader app.
Execute it in a cron like this:

``` nix
systemd.services.nextcloud-news-cron = {
  script = "${pkgs.nextcloud-news-updater}/bin/nextcloud-news-updater -i 30 --mode singlerun ${pkgs.nextcloud}";
  environment = { NEXTCLOUD_CONFIG_DIR = "/etc/nextcloud"; };
};
systemd.timers.nextcloud-news-cron = {
  enable = true;
  partOf = [ "nextcloud-news-cron.service" ];
  timerConfig = {
    OnCalendar = "*-*-* *:00,30:00";
    Persistent = true;
  };
};
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19155
base-commit: 8eae96d70c18f2a1015796e8aa0ff84463f4711c
