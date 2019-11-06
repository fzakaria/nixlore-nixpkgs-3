From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 14:20:45 +0000
Message-ID: <72862.rc343119538@nixpkgs.nixlore.dev>
In-Reply-To: <72862.rc342995950@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev> <72862.rc342995950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#discussion_r343119538
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
> @@ -1,41 +1,44 @@
> [...]
>  # ntopng includes LuaJIT, mongoose, rrdtool and zeromq in its third-party/
>  # directory, but we use luajit, zeromq, and rrdtool from nixpkgs
>  
> -stdenv.mkDerivation rec {
> -  name = "ntopng-2.0";
> +let
> +  ndpi = fetchurl {
> +    url = "https://github.com/ntop/nDPI/archive/2.6.tar.gz";

Too bad, but what do I do then? I mean, after fetching the files, say via `fetchFromGitHub`, I need to put it into the build directory, since it needs to be writable. Do I have to make it a (sub-)derivation then?
