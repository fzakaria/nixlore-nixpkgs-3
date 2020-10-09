From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 09 Oct 2020 07:57:00 +0000
Message-ID: <80272.rc502252910@nixpkgs.nixlore.dev>
In-Reply-To: <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r502252910
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -570,7 +570,7 @@ self: super:
>        attrs =
>          if (abiCompat == null || lib.hasPrefix abiCompat version) then
>            attrs_passed // {
> -            buildInputs = attrs_passed.buildInputs ++ [ libdrm.dev ]; patchPhase = ''
> +            buildInputs = attrs_passed.buildInputs ++ [ libdrm.dev ]; postPatch = ''

This commit as well may be squashed with the next one.
