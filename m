From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandi-cli: 0.19 -> 1.3
Date: Fri, 30 Nov 2018 20:11:28 +0000
Message-ID: <51284.rc237988563@nixpkgs.nixlore.dev>
In-Reply-To: <51284.patch.4ed2dd919b31@nixpkgs.nixlore.dev>
References: <51284@nixpkgs.nixlore.dev> <51284.patch.4ed2dd919b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51284#discussion_r237988563
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gandi-cli/default.nix b/pkgs/tools/networking/gandi-cli/default.nix
> @@ -5,10 +5,10 @@ with pythonPackages;
>  buildPythonPackage rec {
>    namePrefix = "";
>    name = "gandi-cli-${version}";

```suggestion
 pname = "gandi-cli";
```
`buildPython*` will put `pname` and `version` together to make `name`.
