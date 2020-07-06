From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: 0.16.0-rc.2 -> 0.16.1
Date: Mon, 06 Jul 2020 21:03:28 +0000
Message-ID: <83701.c654464227@nixpkgs.nixlore.dev>
In-Reply-To: <83701@nixpkgs.nixlore.dev>
References: <83701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-654464227
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my 20.03, this crashes with

Same on Ubuntu  now.

I found the solution:

```diff
   profile = ''
     export LC_ALL=C.UTF-8
+  ''
+  # Fixes file open dialog error
+  #     GLib-GIO-ERROR **: 20:36:48.243: No GSettings schemas are installed on the system
+  # See https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-608034097
+  + ''
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
   '';
```

I copied this solution from: https://github.com/NixOS/nixpkgs/blob/d986fccd9d8873131ff16eda16a17772e1488a16/pkgs/applications/misc/devdocs-desktop/default.nix#L21 after googling around and then searching for `git grep -C 1000 XDG_DATA_DIRS pkgs/ | grep -i appimage` in nixpkgs.

I've also upgraded to the latest point release.

@srhb please retest :)
