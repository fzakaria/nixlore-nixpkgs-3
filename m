From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Merge pull request #78307 from blanky0230/nixos-tuxedo-keyboard
Date: Fri, 24 Jan 2020 10:49:52 +0000
Message-ID: <78307.rc370574751@nixpkgs.nixlore.dev>
In-Reply-To: <78307.rc370417965@nixpkgs.nixlore.dev>
References: <78307@nixpkgs.nixlore.dev> <78307.rc370417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78307#discussion_r370574751
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "tuxedo-keyboard";
> +    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
> +    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
> +  };
> +
> +  preConfigure = ''
> +    substituteInPlace Makefile --replace '/lib/modules/' "${kernel.dev}/lib/modules/"
> +    substituteInPlace Makefile --replace '$(shell uname -r)' "${kernel.modDirVersion}"

That works like a charm! Thanks!
