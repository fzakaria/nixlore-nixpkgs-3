From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Sat, 18 Apr 2020 04:45:02 +0000
Message-ID: <71286.rc410619999@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r410619999
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libusb1
> +  ];
> +
> +  # TODO Several modules have been renamed for python3. ReadTimeout
> +  # doesn't appear to be part of pylibftdi at all... These changes
> +  # should be upstreamed.
> +  patches = [
> +    ./make-python3-compatible.patch

Please use `fetchpatch` to pull the upstream patch from https://bitbucket.org/codedstructure/pylibftdi/commits/3afa277f54d0585945e68d0a7b9a32d7b7c7e7d4/raw
Or bump to version 1.18.1 which supports python 3 [1].

[1] https://pypi.org/project/pylibftdi/
