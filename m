From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snscrape: init at 0.1.3
Date: Mon, 24 Dec 2018 10:03:46 +0000
Message-ID: <52758.rc243808597@nixpkgs.nixlore.dev>
In-Reply-To: <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
References: <52758@nixpkgs.nixlore.dev> <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52758#discussion_r243808597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin
> +    snscrape --help
> +  '';
> +
> +  propagatedBuildInputs = [ requests lxml beautifulsoup4 ];
> +
> +  meta = with stdenv.lib; {

```suggestion
   meta = with lib; {
```
