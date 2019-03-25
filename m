From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearch-curator: add top-level package using older click
Date: Mon, 25 Mar 2019 00:37:40 +0000
Message-ID: <58031.rc268462992@nixpkgs.nixlore.dev>
In-Reply-To: <58031.patch.c0409de98d07@nixpkgs.nixlore.dev>
References: <58031@nixpkgs.nixlore.dev> <58031.patch.c0409de98d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58031#discussion_r268462992
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2534,6 +2534,18 @@ in
> [...]
> +        version = "6.7";
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "f15516df478d5a56180fbf80e68f206010e6d160fc39fa508b65e035fd75130b";
> +        };
> +      });
> +    };
> +  }).pkgs; toPythonApplication elasticsearch-curator;

Minor nitpick. `toPythonApplication` could be put into `packageOverrides`. This would remove usage of `with`:
```
elasticsearch-curator = let 
  packageOverrides = self: super: {
    elasticsearch-curator = super.toPythonApplication super.elasticsearch-curator;
    click = super.click...
  };
  customPythonPackages = (python3.overrde { inherit packageOverrides; }).pkgs;
in
  customPythonPackages.elasticsearch-curator;
```
It looks kinda miracle, that `elasticsearch-curator` didn't select `self.elasticsearch-curator` from outer scope...
