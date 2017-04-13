From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:39:26 +0000
Message-ID: <23026.rc111301227@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc102092801@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc102092801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111301227
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,120 @@
> [...]
> +# We copy the Nix closure first because we need to invoke its tools  to register store path validity
> +for i in $nix_closure $other_closures; do
> +    # We support closures both in the format produced by `nix-store --export` and by `exportReferencesGraph`,
> +    # mostly because there doesn't seem to be a single format that can be produced outside of a nix build and
> +    # inside one. See https://github.com/NixOS/nix/issues/1242 for more discussion.
> +    if [[ "$i" =~ \.closure$ ]]; then
> +        echo "importing serialized closure $i to $mountPoint..."
> +        fakechroot -- chroot $mountPoint nix-store --import < $i

FYI, with `1.12` I think you can just set the store to be a store at a different root without `fakechroot`
