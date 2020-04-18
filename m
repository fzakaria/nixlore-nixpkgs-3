From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Sat, 18 Apr 2020 04:45:42 +0000
Message-ID: <71286.rc410620219@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r410620219
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  # TODO Several modules have been renamed for python3. ReadTimeout
> +  # doesn't appear to be part of pylibftdi at all... These changes
> +  # should be upstreamed.
> +  patches = [
> +    ./make-python3-compatible.patch
> +    ./fix-search-paths.patch

This patch is pointless as you replace "find_library('libusb1')" again in the postPatch phase. Please remove.
