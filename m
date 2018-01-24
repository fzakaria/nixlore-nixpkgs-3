From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Wed, 24 Jan 2018 00:46:21 +0000
Message-ID: <34198.rc163426023@nixpkgs.nixlore.dev>
In-Reply-To: <34198.rc163410843@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.rc163410843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163426023
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0l1bfa0icng9vdwya00ff48fhvjazi5610ylbhl35qi13d6xqfc6";
>    };
>  
> +  depsBuildBuild = stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) file;

This is needed to avoid infinite recursion, or at least that's why it's present.  Sounds like comment is needed, at least!
