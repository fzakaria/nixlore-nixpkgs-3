From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Tue, 28 Apr 2020 03:54:33 +0000
Message-ID: <71286.rc416307518@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r416307518
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pylibftdi/driver.py \
> +      --replace "self._load_library('libusb')" "'${libusb1.out}/lib/libusb1.so'" \
> +      --replace "self._load_library('libftdi')" "'${libftdi1.out}/lib/libftdi1.so'"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://bitbucket.org/codedstructure/pylibftdi/src/default/;

```suggestion
    homepage = "https://bitbucket.org/codedstructure/pylibftdi/src/default/";
```
