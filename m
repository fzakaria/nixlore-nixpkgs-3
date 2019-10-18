From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Fri, 18 Oct 2019 18:53:03 +0000
Message-ID: <71286.rc336631568@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r336631568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    substituteInPlace pylibftdi/examples/serial_transfer.py --replace \
> +      ", ReadTimeout" ""
> +
> +    substituteInPlace pylibftdi/driver.py --replace \
> +      "find_library(dll)" \
> +      "'${libftdi1.out}/lib/libftdi1.so' if dll in self._lib_search['libftdi'] else '${libusb1.out}/lib/libusb-1.0.so' if dll in self._lib_search['libusb'] else find_library(dll)"
> +  '';

I'm not the biggest fan of the nested if, I think it would be slightly better to create a patch and just have 

```
  patches = [
    ./make-python3-compatible.patch
    ./fix-search-paths.patch
  ];
```
