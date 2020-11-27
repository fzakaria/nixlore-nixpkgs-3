From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Fri, 27 Nov 2020 01:06:48 +0000
Message-ID: <88006.rc531287607@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r531287607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,12 +1,17 @@
> [...]
>  let
>    options = {
>      touch = libXi != null;
>      pulseaudio = false;
> +  } // lib.optionalAttrs withMono {
> +    module_mono_enabled = "yes";
> +    mono_static = "yes";
> +    mono_prefix = "${mono}";

```suggestion
    mono_prefix = mono;
```
