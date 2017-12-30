From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Steam controller userspace driver
Date: Sat, 30 Dec 2017 11:14:42 +0000
Message-ID: <33201.rc159121010@nixpkgs.nixlore.dev>
In-Reply-To: <33201.rc159120876@nixpkgs.nixlore.dev>
References: <33201@nixpkgs.nixlore.dev> <33201.rc159120876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33201#discussion_r159121010
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb1/default.nix b/pkgs/development/python-modules/libusb1/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "03b7xrz8vqg8w0za5r503jhcmbd1ls5610jcja1rqz833nf0v4wc";
> +  };
> +
> +  patchPhase = lib.optionalString stdenv.isLinux ''
> +    substituteInPlace usb1/libusb1.py --replace \
> +      "ctypes.util.find_library(base_name)" "'${libusb1}/lib/libusb-1.0.so'"

That was fast! Thank you. I don't know how to use this. Any examples?
