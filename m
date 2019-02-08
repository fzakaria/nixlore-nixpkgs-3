From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] Keybase updates
Date: Fri, 08 Feb 2019 16:04:37 +0000
Message-ID: <55429.rc255132288@nixpkgs.nixlore.dev>
In-Reply-To: <55429.rc255055128@nixpkgs.nixlore.dev>
References: <55429@nixpkgs.nixlore.dev> <55429.rc255055128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55429#discussion_r255132288
X-GitHub-Login: kalbasit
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

Using `fetchFromGitHub` does not work on Darwin. Please see 8da3c3648a0279f78a130abe10941a68fec7240a for context.
