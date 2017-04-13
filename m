From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:39:54 +0000
Message-ID: <23026.rc111301264@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111301264
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,126 @@
> [...]
> +        done
> +        # Register the paths in the input closures as valid. This is necessary
> +        # to prevent them from being deleted the first time we install
> +        # something.  (I.e., Nix will see that, e.g., the glibc path is not
> +        # valid, delete it to get it out of the way, but as a result nothing
> +        # will work anymore.)
> +
> +        fakechroot -- chroot $mountPoint nix-store --register-validity < $i

ditto
