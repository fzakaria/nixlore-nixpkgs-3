From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: use placeholder for PREFIX
Date: Thu, 20 Dec 2018 23:34:08 +0000
Message-ID: <52599.rc243450911@nixpkgs.nixlore.dev>
In-Reply-To: <52599.patch.8032edf6af80@nixpkgs.nixlore.dev>
References: <52599@nixpkgs.nixlore.dev> <52599.patch.8032edf6af80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52599#discussion_r243450911
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -9,11 +17,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0jabhjx77yppr7x38bkfww6n2a480gj62rw0qp7prhdmg19mf766";
>    };
>  
> -  installFlags = "DESTDIR=\${out} PREFIX= LDCONFIG=true";
> +  makeFlags = lib.optional (arch != null) "ARCH=${arch}";
> +
> +  installFlags = [ "DESTDIR=\${out}" "PREFIX=" "LDCONFIG=true" ];

It's usually a good idea to put these in makeFlags in case PREFIX/DESTDIR are hardcoded into source code somewhere.
