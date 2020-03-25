From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: init at 0.9.81
Date: Wed, 25 Mar 2020 20:27:51 +0000
Message-ID: <80458.rc398147473@nixpkgs.nixlore.dev>
In-Reply-To: <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
References: <80458@nixpkgs.nixlore.dev> <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80458#discussion_r398147473
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname   = "pytorch-metric-learning";
> +  version = "0.9.73";
> +
> +  disabled = isPy27;

```suggestion
  disabled = !isPy3k;
```
Both should work fine.
