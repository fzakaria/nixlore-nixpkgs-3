From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clamav module: make services.clamav.daemon.enable actually work
Date: Fri, 27 Oct 2017 18:32:11 +0000
Message-ID: <30870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30870
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turning `services.clamav.daemon.enable = true` without `updater.enable` also to `true` had no effect. This PR fixes this and replaces some `mkIf`'s with `optionalAttrs`.

The issue seems to be that `mkIf cfg.updater.enable or cfg.daemon.enable { ... }` was parsed as `mkIf (cfg.updater.enable or cfg.daemon.enable) { ... }` (`or` binds stronger than function application), which then was always equivalent to `mkIf cfg.updater.enable { ... }`, as the option was always defined, be it with its default value or with its user-defined value.

Thanks @rycee for your help in understanding how it was actually able to parse and execute semi-correctly before this change! (I was convinced the `or` was nixpkgs' `lib.or`, before that)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30870
base-commit: b601d87cd65009dceacff3b8efa39c6ae0451558
