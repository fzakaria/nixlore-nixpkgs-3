From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caps lock indicator light does not work during stage 1 boot
Date: Mon, 18 Jan 2016 19:55:34 +0000
Message-ID: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During stage 1 of booting, caps lock itself is fine, but the indicator light on my USB keyboard stays off, always.

This appears to be a known issue in Debian; see [Stack Exchange](http://unix.stackexchange.com/questions/136817/caps-lock-led-not-working-on-linux-console) and [the Debian bug](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=514464). NixOS is using Debian's git repository for console-setup; see [pkgs/tools/X11/ckbcomp/default.nix](https://github.com/NixOS/nixpkgs/blob/b2f8c7221b4ca3e86e83c160fe5790ca05bc25cb/pkgs/tools/X11/ckbcomp/default.nix#L8). So, I think we've inherited this bug, except that later boot stages fix it.

If you're wondering, this is an inconvenience when typing my LUKS password; I can't accurately type a 60-character mixed-case password without visual feedback using the shift key, so I've gotten in the habit of using caps lock. That's harder now, since I have to carefully track its state mentally instead of relying on the indicator.

This worked until a couple months ago, and I only just decided it was worth filing an issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12456
