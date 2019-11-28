From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Thu, 28 Nov 2019 00:58:52 +0000
Message-ID: <74373.rc351553084@nixpkgs.nixlore.dev>
In-Reply-To: <74373.patch.db091af22841@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev> <74373.patch.db091af22841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#discussion_r351553084
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
> @@ -1,10 +1,23 @@
> [...]
> +, mpd2
> +, mutagen
> +, pygobject3
> +, wrapGAppsHook
>  }:
>  
> -stdenv.mkDerivation rec {
> +buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```
