From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-utils: init at 1.3
Date: Wed, 09 May 2018 06:00:11 +0000
Message-ID: <40042.rc186937687@nixpkgs.nixlore.dev>
In-Reply-To: <40042.patch.4a2bf9c4ec64@nixpkgs.nixlore.dev>
References: <40042@nixpkgs.nixlore.dev> <40042.patch.4a2bf9c4ec64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40042#discussion_r186937687
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/input-utils/default.nix b/pkgs/os-specific/linux/input-utils/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # Use proper include path for kernel include files.
> +    substituteInPlace ./name.sh       --replace "/usr/include/linux/" "${stdenv.glibc.dev}/include/linux/"
> +    substituteInPlace ./lirc.sh       --replace "/usr/include/linux/" "${stdenv.glibc.dev}/include/linux/"
> +  '';
> +
> +  makeFlags = [
> +    "prefix=$(out)"
> +    "STRIP="

I think STRIP=strip is preferred.
