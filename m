From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 13 Aug 2019 19:25:34 +0000
Message-ID: <34058.rc313571878@nixpkgs.nixlore.dev>
In-Reply-To: <34058.patch.59e1275999e7@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev> <34058.patch.59e1275999e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#discussion_r313571878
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

This always prints `setting up /etc...` from the activation script. I could imagine a `--silent` switch to `nixos-enter`, suppressing all activation script output, as this might be confusing if printed before a second `passwd` attempt. Don't know whether that's a good idea though... :neutral_face:
