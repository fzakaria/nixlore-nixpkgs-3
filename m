From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: use placeholder for PREFIX
Date: Fri, 21 Dec 2018 19:31:43 +0000
Message-ID: <52599.rc243672893@nixpkgs.nixlore.dev>
In-Reply-To: <52599.rc243564763@nixpkgs.nixlore.dev>
References: <52599@nixpkgs.nixlore.dev> <52599.rc243564763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52599#discussion_r243672893
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0jabhjx77yppr7x38bkfww6n2a480gj62rw0qp7prhdmg19mf766";
>    };
>  
> -  installFlags = "DESTDIR=\${out} PREFIX= LDCONFIG=true";
> +  makeFlags = [ "DESTDIR=\${out}" "PREFIX=" "LDCONFIG=true" "ARCH=${stdenv.hostPlatform.parsed.cpu.name}" ];

Done
