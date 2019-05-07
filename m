From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jo: 1.1 -> 1.2
Date: Tue, 07 May 2019 12:10:05 +0000
Message-ID: <61040.rc281596176@nixpkgs.nixlore.dev>
In-Reply-To: <61040.patch.3de0aae69c86@nixpkgs.nixlore.dev>
References: <61040@nixpkgs.nixlore.dev> <61040.patch.3de0aae69c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61040#discussion_r281596176
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jo/default.nix b/pkgs/development/tools/jo/default.nix
> @@ -1,15 +1,14 @@
>  {stdenv, fetchFromGitHub, autoreconfHook}:
>  
>  stdenv.mkDerivation rec {
> -  name = "jo-${version}";
> -  version = "1.1";
> +  name    = "jo-${version}";

hmm, I'm no big fan of this alignment.
1. It wastes more space
2. If we, for example, change name to pname, we either generate diff noise or leave it inconsistent.
