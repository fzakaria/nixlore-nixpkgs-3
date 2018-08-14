From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLib setup hook does not move schemas
Date: Tue, 14 Aug 2018 21:53:25 +0000
Message-ID: <45043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/d2f75c32de78efb5be439e9826be6447efe0166d, I added a `lib` output to nm-applet. This caused the glib setup hook to no longer apply, since it expects the gsettings schemas in `lib` output:

https://github.com/NixOS/nixpkgs/blob/44a4370b1f3aa2b1b2416d8c09b8df6900f5c449/pkgs/development/libraries/glib/setup-hook.sh#L18

I wonder when this is applicable, since the schemas will only go to `!outputLib` when install flags set by the hook apply, but then they will already be in the correct directory.

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45043
