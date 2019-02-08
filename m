From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] Keybase updates
Date: Fri, 08 Feb 2019 19:21:09 +0000
Message-ID: <55429.rc255205383@nixpkgs.nixlore.dev>
In-Reply-To: <55429.rc255055128@nixpkgs.nixlore.dev>
References: <55429@nixpkgs.nixlore.dev> <55429.rc255055128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55429#discussion_r255205383
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -1,22 +1,20 @@
> [...]
>    dontRenameImports = true;
>  
> -  src = fetchFromGitHub {
> -    owner  = "keybase";
> -    repo   = "client";
> -    rev    = "v${version}";
> -    sha256 = "1gfxnqzs8msxmykg1zrhrrl2slmb29gl7b8s4m2g44zxaj91gfi9";
> +  src = fetchurl {

We'd get a major loss there as the automatically generated archives are not stable and can result in a different hash, which is something we don't want. It's less a problem to just use fetchurl for darwin and open that risk as this would never build on that platform if we didn't.

Commit msg for context
> fetchFromGitHub and thus fetchzip hashes the contents of the archive and
not the archive itself. Unicode file names lead to different checksums
on HFS+ vs. other file systems because of Unicode normalisation

Though it might be worth checking if we can eliminate this problem in the near future by identifying the problematic file upstream.
