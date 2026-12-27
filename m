From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uefi-firmware-parser: fix pname to match dist metadata
Date: Sun, 27 Dec 2026 18:40:09 +0000
Message-ID: <554072.rc5067872259@nixpkgs.nixlore.dev>
In-Reply-To: <554072.patch.d0008c43e474@nixpkgs.nixlore.dev>
References: <554072@nixpkgs.nixlore.dev> <554072.patch.d0008c43e474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554072#discussion_r5067872259
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uefi-firmware/default.nix b/pkgs/development/python-modules/uefi-firmware/default.nix
> @@ -8,7 +8,9 @@
>  }:
>  
>  buildPythonPackage (finalAttrs: {
> -  pname = "uefi-firmware-parser";
> +  # The distribution is published as `uefi_firmware`; the project and its
> +  # binary are `uefi-firmware-parser`.
> +  pname = "uefi_firmware";

```suggestion
  pname = "uefi-firmware";
```

> Attribute names in python-packages.nix as well as pnames should match the library’s name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz). If necessary, pname has to be given a different value within fetchPypi.
