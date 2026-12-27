From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkLibretroCore: disable the retroarch launcher on darwin
Date: Sun, 27 Dec 2026 19:46:23 +0000
Message-ID: <608085.rc5068149134@nixpkgs.nixlore.dev>
In-Reply-To: <608085.rc5067421946@nixpkgs.nixlore.dev>
References: <608085@nixpkgs.nixlore.dev> <608085.rc5067421946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608085#discussion_r5068149134
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
> @@ -10,6 +10,9 @@
>  }:
>  
>  let
> +  # The core launchers are of no use here, and they would make the cores
> +  # rebuild with every retroarch-bare update
> +  coresWithoutLauncher = map (c: c.overrideAttrs { includeRetroArch = false; }) cores;

AFAIK to use `override` we would need to touch each one of the cores, because right now `includeRetroArch` is only an argument of `mkLibretroCore`, which reads it back from finalAttrs, so `overrideAttrs` works.

I tried `override` on `fceumm` and it fails to evaluate, `overrideAttrs` works.
