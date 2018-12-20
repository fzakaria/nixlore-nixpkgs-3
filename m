From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: use placeholder for PREFIX
Date: Thu, 20 Dec 2018 23:48:13 +0000
Message-ID: <52599.rc243453497@nixpkgs.nixlore.dev>
In-Reply-To: <52599.rc243450796@nixpkgs.nixlore.dev>
References: <52599@nixpkgs.nixlore.dev> <52599.rc243450796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52599#discussion_r243453497
X-GitHub-Login: lopsided98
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

Oh I see that now; I misunderstood how the `ARCH` logic worked.
