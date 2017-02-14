From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Tue, 14 Feb 2017 16:46:11 +0000
Message-ID: <22789.rc101082708@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r101082708
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7242,6 +7244,37 @@ with pkgs;
> [...]
> +  };
> +          
> +  freeipa = callPackage ../os-specific/linux/freeipa {
> +    kerberos = freeipaKerberos;
> +    sasl = cyrus_sasl;
> +    # ipa-join requires curl with krb5 GSSAPI delegation
> +    curl = freeipaCurl;
> +    inherit (python27Packages)

while we typically pass in packages individually, in the case of Python we always pass in the whole set. Therefore, pass in either `python2` (and use the pkgs with `python2.pkgs`) or `python2Packages` (and get the interpreter with `python2Packages.python`).
