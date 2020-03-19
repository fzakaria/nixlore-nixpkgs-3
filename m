From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onesixtyone: init at unstable-2019-12-26
Date: Thu, 19 Mar 2020 19:22:09 +0000
Message-ID: <78609.rc395265156@nixpkgs.nixlore.dev>
In-Reply-To: <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
References: <78609@nixpkgs.nixlore.dev> <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78609#discussion_r395265156
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onesixtyone/default.nix b/pkgs/tools/security/onesixtyone/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "trailofbits";
> +    repo = "onesixtyone";
> +    rev = "9ce1dcdad73d45c8694086a4f90d7713be1cbdd7";
> +    sha256 = "111nxn4pcbx6p9j8cjjxv1j1s7dgf7f4dix8acsmahwbpzinzkg3";
> +  };
> +
> +  buildPhase = ''
> +    gcc -o onesixtyone onesixtyone.c

`stdenv` does not use GCC on Darwin. You probably want to use something like `${stdenv.cc}/bin/cc` instead.
