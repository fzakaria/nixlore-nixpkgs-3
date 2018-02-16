From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idsk : init at unstable-2018-02-11
Date: Fri, 16 Feb 2018 18:15:41 +0000
Message-ID: <35045.rc168831666@nixpkgs.nixlore.dev>
In-Reply-To: <35045.rc168826528@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev> <35045.rc168826528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045#discussion_r168831666
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
> @@ -0,0 +1,33 @@
> +
> +{ stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +
> +	pname = "idsk";
> +  version = "0.16";

It refers to the version display : 
"iDSK version 0.16 (by Demoniak, Sid, PulkoMandy), http://github.com/cpcsdk"
But i will change to unstable-YYYY-MM-DD if it more compliant.
The problem i see with such name, they don't really express the version + git for a user (that use 0.14 for example, and will get a unstable-2018-xx-xx thing).
