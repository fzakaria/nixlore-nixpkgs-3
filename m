From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Tue, 28 Nov 2017 23:16:20 +0000
Message-ID: <31637.rc153652502@nixpkgs.nixlore.dev>
In-Reply-To: <31637.rc153192070@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev> <31637.rc153192070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#discussion_r153652502
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "out" "dev" ];
>  
> -  buildInputs = [ cmake unzip ];
> +  buildInputs = [ cmake unzip ] ++ lib.optional stdenv.isDarwin boost;

Yeah boost is an optional dependency of opencolorio. It will be used by opencolorio automatically if it's found. MacOS builds seem to need it for some compatibility libraries while Linux seems to not need it.
