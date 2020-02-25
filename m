From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 11:29:34 +0000
Message-ID: <80931.rc383821832@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383801917@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383801917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383821832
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

However I also need to pipe in the customized configuration for smartdns via modification on `script` or `ExecStart`, and packages like `stubby` or `dnsmasq` also do so. Both of them have not used the service file provided by upstream. And I don't see how to do both, additional patch doesn't seem to work.
