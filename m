From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update supervise, supervise_api
Date: Sat, 30 Dec 2017 00:47:53 +0000
Message-ID: <33144.rc159113502@nixpkgs.nixlore.dev>
In-Reply-To: <33144.rc159024883@nixpkgs.nixlore.dev>
References: <33144@nixpkgs.nixlore.dev> <33144.rc159024883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33144#discussion_r159113502
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/supervise/default.nix b/pkgs/tools/system/supervise/default.nix
> @@ -1,22 +1,15 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>  
>    name = "supervise-${version}";
> -  version = "1.0.0";
> +  version = "1.1.0";
>  
> -  src = fetchFromGitHub {

Then you could just add ```autoreconfHook``` to the ```nativeBuildInputs``` and that would take care of that.
