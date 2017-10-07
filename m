From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmsxx and pykms: init at 2017-10-03
Date: Sat, 07 Oct 2017 09:01:03 +0000
Message-ID: <30167.rc143326539@nixpkgs.nixlore.dev>
In-Reply-To: <30167.patch.9087f56b3266@nixpkgs.nixlore.dev>
References: <30167@nixpkgs.nixlore.dev> <30167.patch.9087f56b3266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30167#discussion_r143326539
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15595,6 +15595,10 @@ in {
>    pika-pool = callPackage ../development/python-modules/pika-pool { };
>    platformio = callPackage ../development/python-modules/platformio { };
>  
> +  pykms = callPackage ../development/libraries/kmsxx {
> +    pythonBindings = python;

The manual says

> # Dependencies:
> - libdrm
> - Python 3.x (for python bindings)

...so it should be disabled for Python 2.x.

---

Nevermind: https://github.com/tomba/kmsxx/commit/643d678146f0e292ed211e9fe214c145e697d2d4
