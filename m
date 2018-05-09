From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-utils: init at 1.3
Date: Wed, 09 May 2018 05:58:38 +0000
Message-ID: <40042.rc186937475@nixpkgs.nixlore.dev>
In-Reply-To: <40042.patch.4a2bf9c4ec64@nixpkgs.nixlore.dev>
References: <40042@nixpkgs.nixlore.dev> <40042.patch.4a2bf9c4ec64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40042#discussion_r186937475
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/input-utils/default.nix b/pkgs/os-specific/linux/input-utils/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "https://www.kraxel.org/releases/input/input-${version}.tar.gz";
> +    sha256 = "11w0pp20knx6qpgzmawdbk1nj2z3fzp8yd6nag6s8bcga16w6hli";
> +  };
> +
> +  prePatch = ''
> +    # Adds full path to "linux/input.h"
> +    substituteInPlace ./emulate-key.c --replace "linux/input.h" "${stdenv.glibc.dev}/include/linux/input.h"

These two shouldn’t be necessary. Glibc is already in the include path.
