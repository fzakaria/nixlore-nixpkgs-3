From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 19:59:10 +0000
Message-ID: <83359.rc398131740@nixpkgs.nixlore.dev>
In-Reply-To: <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398131740
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dipy";
> +  version = "1.1.1";
> +
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner  = pname;

```suggestion
    owner  = "dipy";
```
See https://github.com/NixOS/nixpkgs/pull/78872#discussion_r375371767 for me making the same sort-of-mistake & comments on why not.
