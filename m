From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 13 Aug 2019 20:10:44 +0000
Message-ID: <34058.rc313589854@nixpkgs.nixlore.dev>
In-Reply-To: <34058.rc313571878@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev> <34058.rc313571878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#discussion_r313589854
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -131,24 +134,29 @@ touch "$mountPoint/etc/NIXOS"
> [...]
> -            exit $exit_code
> -        fi
> +        echo 'setting root password...'
> +
> +        # Ask the password until it succeeds or MAX_PASSWD_ATTEMPTS is reached
> +        for ATTEMPT in $(seq 1 $MAX_PASSWD_ATTEMPTS); do
> +          set +e
> +          nixos-enter --root "$mountPoint" -c '/nix/var/nix/profiles/system/sw/bin/passwd' && break

> That is probably coming from [...] not nixos-enter

Yes, hence the the proposal to silence all activation script output when running `nixos-enter`, which it executes.

It is questionable whether `echo`ing that makes sense, but the activation script may print other stuff as well, so I still think a `--silent`-option to `nixos-enter` _could_ make sense anyways.
