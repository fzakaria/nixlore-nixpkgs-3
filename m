From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Thu, 23 Apr 2020 13:47:13 +0000
Message-ID: <85707.c618403624@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-618403624
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt that's the problem. The patch is rejected due to a file that's modified, not new (specifically, test/litest.h). And `wget`ing the patch and adding it directly doesn't fix the problem:

```nix
# wget https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/384.patch
pkgs.libinput.overrideAttrs (old: {
  patches = old.patches ++ [ ./384.patch ];
})
```

is still rejected for the same reason.

Here is the .rej file:
```diff
--- test/litest.h
+++ test/litest.h
@@ -302,6 +302,7 @@ enum litest_device_type {
  LITEST_WACOM_ISDV4_4200_PEN,
  LITEST_ALPS_3FG,
  LITEST_ELAN_TABLET,
+ LITEST_ABSINFO_OVERRIDE,
 };

 #define LITEST_DEVICELESS  -2
```

While it would probably be possible to edit the patch directly, upgrading seems much less error-prone to me.
