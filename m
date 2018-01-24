From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Wed, 24 Jan 2018 14:15:18 +0000
Message-ID: <34198.rc163557872@nixpkgs.nixlore.dev>
In-Reply-To: <34198.rc163410843@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.rc163410843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163557872
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0l1bfa0icng9vdwya00ff48fhvjazi5610ylbhl35qi13d6xqfc6";
>    };
>  
> +  depsBuildBuild = stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) file;

Oh oops. I meant to say `file` doesn't have a target platform. So yes it should be conditional bit it should also be in `nativeBuildInputs`.
