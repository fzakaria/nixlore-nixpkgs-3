From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Wed, 30 Oct 2019 13:23:01 +0000
Message-ID: <72057.rc340608716@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853874@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r340608716
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    python3Packages.lxml # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +  ];
> +
> +  buildInputs =
> +    if enableSystemd then [udev] else [eudev];
> +
> +  preConfigure = ''
> +    patchShebangs .

From IRC:

@nh2:

> for https://github.com/NixOS/nixpkgs/pull/72057#discussion_r339853874, I understand your argument against catch-all `patchShebangs .` for cross-compilation. But what should I use instead when I know it will run on the target machine?

@worldofpeace:

> you shouldn't have to do anything I think. but if you run patchShebangs once on the file/s and, for example, it gets build time bash, it won't run again on that file changing it to the other version. so what I do is run unpackPhase and patchShebangs in the unpacked archive and find what files just need to be patched for the build.

@nh2:

> but these files contain e.g. `/bin/sh`. Doesn't that mean they won't run on the target system?

@worldofpeace 

> I'm not sure I understand, that makes it sound like if you don't run patchShebangs at postPatch it isn't ran at all. and it's still going to happen in fixup, it's just interpreters that are already patched and in the nix store are going to be untouched when we reach that phase, and you'll have the wrong version of the interpreter

@nh2 

> ah, so you're saying that mkDerivation will patch all the _remaining_ files for me (so that they can run on the target) after the build phase is done? E.g. it will replace the shebangs of the remaining bash files by the bash version that run on the cross-compile target?

@worldofpeace 

> I believe so, the hook has fixupOutputHooks+=(patchShebangsAuto)

> with https://github.com/NixOS/nixpkgs/pull/43833 I believe it's actually correct now

> note it was reverted several times, but it's there now

> ok thanks, I will give a shot at minimising it then
