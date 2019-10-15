From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Tue, 15 Oct 2019 11:26:14 +0000
Message-ID: <63827.rc334894561@nixpkgs.nixlore.dev>
In-Reply-To: <63827.rc334725455@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev> <63827.rc334725455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#discussion_r334894561
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/monosat/default.nix b/pkgs/applications/science/logic/monosat/default.nix
> @@ -23,7 +23,7 @@ let
>    core = stdenv.mkDerivation {
>      name = "${pname}-${version}";
>      inherit src;
> -    buildInputs = [ cmake zlib gmp jdk8 ];
> +    buildInputs = [ cmake zlib gmp jdk8 git ];

You're right. I thought I remember seeing error messages from git not being installed at some point, but I must have been doing something different when that happened.

I've removed the commit that adds git.
