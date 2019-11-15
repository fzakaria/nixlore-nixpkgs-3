From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 16:29:19 +0000
Message-ID: <73461.rc346906601@nixpkgs.nixlore.dev>
In-Reply-To: <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346906601
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +		[
> +			pcre
> +		];
> +
> +		installPhase = ''
> +			mkdir -p $out/bin
> +			cp src/pplatex $out/bin
> +		'';

Maybe just
```bash
runHook preInstall
install -Dm555 src/pplatex "$out"/bin/pplatex
runHook postInstall
```
