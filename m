From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sssd: Port to samba-4.12
Date: Tue, 31 Mar 2020 01:43:54 +0000
Message-ID: <83815.rc400594060@nixpkgs.nixlore.dev>
In-Reply-To: <83815.patch.481be60dd460@nixpkgs.nixlore.dev>
References: <83815@nixpkgs.nixlore.dev> <83815.patch.481be60dd460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83815#discussion_r400594060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
>      url = "https://fedorahosted.org/released/sssd/${pname}-${version}.tar.gz";
>      sha256 = "0ngr7cgimyjc6flqkm7psxagp1m4jlzpqkn28pliifbmdg6i5ckb";
>    };
> +  # https://github.com/SSSD/sssd/pull/976

Reading the PR, it does not work and is buggy. Please use https://github.com/SSSD/sssd/commit/bc56b10aea999284458dcc293b54cf65288e325d via `fetchpatch` instead.
