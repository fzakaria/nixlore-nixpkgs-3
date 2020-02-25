From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 10:54:22 +0000
Message-ID: <80931.rc383805080@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383801917@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383801917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383805080
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "06kgmahgma0ybhacqzj5sfazmhzs3p27a0sxik4xbbk3dyqn9ykj";
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  sourceRoot = "source/src";
> +
> +  installPhase = "install -Dm755 smartdns $out/bin/smartdns";

> Could you also install the service file? Will need to be patched similarly to https://git.archlinux.org/svntogit/community.git/tree/trunk/systemd.patch?h=packages/smartdns

I manually wrote the service inside module.
