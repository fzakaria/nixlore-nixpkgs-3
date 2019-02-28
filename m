From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.aiounifi: init at 4 + a few other minor updates to satisfy HA
Date: Thu, 28 Feb 2019 06:54:26 +0000
Message-ID: <56508.rc261065318@nixpkgs.nixlore.dev>
In-Reply-To: <56508.patch.07708fa61ef7@nixpkgs.nixlore.dev>
References: <56508@nixpkgs.nixlore.dev> <56508.patch.07708fa61ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56508#discussion_r261065318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiounifi/default.nix b/pkgs/development/python-modules/aiounifi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  # upstream has no tests
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
