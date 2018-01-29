From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xautolock service failed to execute locker
Date: Mon, 29 Jan 2018 04:24:23 +0000
Message-ID: <34371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34371
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello, recently I found xautolock service failed to auto lock on my computer. (Not sure how long it has been broken)

`locker = "slock"` and `locker = "i3lock -i /path/to/img"` do not work anymore because the binary file `slock` (and `i3lock`) cannot be found in the `PATH`. (`PATH` env var used by the xautolock service)

Use `locker = "${pkgs.i3lock}/bin/i3lock -i /path/to/img"` instead of `locker = "i3lock -i /path/to/img"` and `locker = "/run/wrapper/bin/slock"` instead of `locker = "slock"` can fix the issue.

However, I think we should warn our xautolock service users that their xautolock is broken and need to use absolute path to refer to locker. Without the warning, users may keep assuming their computer will auto lock (This is very dangerous).

Or we should find out which commit causes this issue then apply a workaround to make it work again.

@Ma27 @WilliButz any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34371
