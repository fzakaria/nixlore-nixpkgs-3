From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 04 Apr 2017 11:15:17 +0000
Message-ID: <24610.rc109635113@nixpkgs.nixlore.dev>
In-Reply-To: <24610.patch.d86caa3216dc@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.patch.d86caa3216dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r109635113
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib.systems.doubles;
> +
> +let mseteq = x: y: lib.sort lib.lessThan x == lib.sort lib.lessThan y; in
> +
> +{
> +  all = assertTrue (mseteq all (linux ++ darwin ++ cygwin ++ freebsd ++ openbsd ++ netbsd ++ illumos));
> +
> +  arm = assertTrue (mseteq arm [ "armv5tel-linux" "armv6l-linux" "armv7l-linux" "aarch64-linux" ]);

I think there was a commit, which removed explicitly aarch64 from arm, because the cpu architecture is different.
