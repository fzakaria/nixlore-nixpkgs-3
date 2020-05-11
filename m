From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Mon, 11 May 2020 14:39:29 +0000
Message-ID: <86581.c626744574@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-626744574
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli your suggestion works indeed. I applied the following patch to systemd
```
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -169,6 +169,8 @@ in stdenv.mkDerivation {
 
     substituteInPlace src/journal/catalog.c \
       --replace /usr/lib/systemd/catalog/ $out/lib/systemd/catalog/
+
+    substituteInPlace src/login/logind-dbus.c --replace /etc/udev/rules.d /run/udev/rules.d
   '';
 
   # These defines are overridden by CFLAGS and would trigger annoying
```

Unfortunately, it triggered MASS rebuild, so I just issued `nix-build -A systemd` and manually replaced `systemd-logind` binary. Ugly, but `loginctl attach` now works, rules appear in `/var/run/udev/rules.d`, as expected.

Settings seem to be active without a reboot, I was able to attach gpu, mouse and keyboard to new seat and X server launched with `X :1 --seat new_seat` detected them all.

What else have to be done to merge it?
