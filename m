From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Wed, 11 Apr 2018 22:33:49 +0000
Message-ID: <38781.rc180917904@nixpkgs.nixlore.dev>
In-Reply-To: <38781.rc180904526@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.rc180904526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r180917904
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "003invnixqy1h4lb358vwrxykxzp15csaddkgq3pqqmswnva5908";
> +  };
> +
> +  hardeningDisable = [
> +    "fortify"
> +  ];
> +
> +  # currently fails, probably because of formatting changes in gdb 8.0

Upstream seems aware that there are gdb issues (https://github.com/sagemath/cysignals/pull/52) but generally not very active. Since its a sagemath project, they'll probably fix it once sage updates its gdb.
