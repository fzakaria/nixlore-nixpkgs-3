From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 20:40:20 +0000
Message-ID: <22281.rc98535424@nixpkgs.nixlore.dev>
In-Reply-To: <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev> <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#discussion_r98535424
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wmutils-opt/default.nix b/pkgs/tools/X11/wmutils-opt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  name = "wmutils-opt-${version}";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wmutils";
> +    repo = "opt";
> +    rev = "v${version}";
> +    sha256 = "0mfhpja2l592i2a3j2l0lg65jhsdw1b57jnv2l0759ngpl4v82zk";

Yeah... hash is now wrong:
```
unpacking source archive /tmp/nix-build-opt-v1.0-src.drv-0/v1.0.tar.gz
output path ‘/nix/store/swar2bmcm82243cb74i0mln8s89s9l8s-opt-v1.0-src’ has r:sha256 hash ‘0gd05qsir1lnzfrbnfh08qwsryz7arwj20f886nqh41m87yqaljz’ when ‘0mfhpja2l592i2a3j2l0lg65jhsdw1b57jnv2l0759ngpl4v82zk’ was expected
```

Put `0gd05qsir1lnzfrbnfh08qwsryz7arwj20f886nqh41m87yqaljz` in there.
