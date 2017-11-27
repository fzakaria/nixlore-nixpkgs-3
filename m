From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Mon, 27 Nov 2017 13:14:05 +0000
Message-ID: <31637.rc153192070@nixpkgs.nixlore.dev>
In-Reply-To: <31637@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#discussion_r153192070
X-GitHub-Login: edolstra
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

This is a bit strange, why does opencolorio depend on Boost on macOS but not on other platforms?
