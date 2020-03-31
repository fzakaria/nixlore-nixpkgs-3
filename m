From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sssd: Port to samba-4.12
Date: Tue, 31 Mar 2020 09:06:51 +0000
Message-ID: <83815.rc400756052@nixpkgs.nixlore.dev>
In-Reply-To: <83815.patch.481be60dd460@nixpkgs.nixlore.dev>
References: <83815@nixpkgs.nixlore.dev> <83815.patch.481be60dd460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83815#discussion_r400756052
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -18,6 +22,7 @@ stdenv.mkDerivation rec {
>      url = "https://fedorahosted.org/released/sssd/${pname}-${version}.tar.gz";
>      sha256 = "0ngr7cgimyjc6flqkm7psxagp1m4jlzpqkn28pliifbmdg6i5ckb";
>    };
> +  patches = [ patch-samba_4_12 ];

It is probably cleaner to put the `fetchpatch` invocation directly to `patches`. Also a comment would be nice. Example:

https://github.com/NixOS/nixpkgs/blob/46ec52f32966f16ce2bdd12bd150841e058988e9/pkgs/desktops/gnome-3/core/gnome-shell/default.nix#L83-L88
