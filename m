From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pylibacl: 0.7.3 -> 0.8.0
Date: Fri, 18 Dec 2026 13:16:35 +0000
Message-ID: <604107.rc4977872726@nixpkgs.nixlore.dev>
In-Reply-To: <604107.patch.678dede13e0d@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev> <604107.patch.678dede13e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107#discussion_r4977872726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218131635.02tEDmyBSR9-vKaVmC7NVuG_RxJ0-AKb21qodE-ovTw@z>

> diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
> @@ -1,28 +1,47 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-nZ/7WA4MWC1d5ZgIf3X2lARYsjgQxhVSkUPGGxcr+SI=";
> +  src = fetchFromGitHub {
> +    owner = "iustin";
> +    repo = "pylibacl";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
