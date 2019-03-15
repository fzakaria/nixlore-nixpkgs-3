From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 02:18:03 +0000
Message-ID: <57519.rc265829990@nixpkgs.nixlore.dev>
In-Reply-To: <57519.rc265815991@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.rc265815991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265829990
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +            <refentrytitle>system</refentrytitle>
> +            <manvolnum>3</manvolnum>
> +          </citerefentry> library function to execute commands.
> +        '';
> +      };
> +
> +      options.confinement.mode = lib.mkOption {
> +        type = types.enum [ "full-apivfs" "chroot-only" ];

I beg to differ here, because the unit options picked by `full-apivfs` are unfortunately quite version-specific to systemd. For example I would rather _avoid_ the need to use the `Protect*` options, because they actually increase the attack surface (because they use a blacklist-approach) but right now there is no better option as you just can enable APIVFS or disable it, rather than specifying which pseudo-fs to mount. Additionally, I also want to get in PID namespacing as soon as systemd provides an option.

That's why the `chroot-only` option gets you to the point where you don't need to worry about future systemd updates. Let's say you only want a chroot without anything else and PID namespacing gets enabled, you need to keep track of that and disable it accordingly (after you're done debugging why your service suddenly fails).
