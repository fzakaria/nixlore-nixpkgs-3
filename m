From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-utils: init at 1.3
Date: Wed, 09 May 2018 14:21:50 +0000
Message-ID: <40042.rc187056730@nixpkgs.nixlore.dev>
In-Reply-To: <40042.rc186937640@nixpkgs.nixlore.dev>
References: <40042@nixpkgs.nixlore.dev> <40042.rc186937640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40042#discussion_r187056730
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/input-utils/default.nix b/pkgs/os-specific/linux/input-utils/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  prePatch = ''
> +    # Adds full path to "linux/input.h"
> +    substituteInPlace ./emulate-key.c --replace "linux/input.h" "${stdenv.glibc.dev}/include/linux/input.h"
> +    substituteInPlace ./input.h       --replace "linux/input.h" "${stdenv.glibc.dev}/include/linux/input.h"
> +    # Use proper include path for kernel include files.
> +    substituteInPlace ./name.sh       --replace "/usr/include/linux/" "${stdenv.glibc.dev}/include/linux/"

I didn't know *what to do* for the `.../include/linux/` folder, looked around nixpkgs and found two patterns:

 * `linuxHeaders`
 * `stdenv.glibc.dev`

Because of what you're saying, I now think that `linuxHeaders` is the better alternative since it would work without glibc, am I right? (I assumed so in my last commit).
