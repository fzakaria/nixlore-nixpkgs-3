From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Sun, 04 Oct 2026 15:58:09 +0000
Message-ID: <570131.rc4178345183@nixpkgs.nixlore.dev>
In-Reply-To: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r4178345183
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004155809.i3i0RXCvhsqjYEc8Olyn8kSqsM5cRjYBz2jWEbl7gw0@z>

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -140,7 +140,12 @@
> [...]
>                  RequiresMountsFor = [
> -                  "/sysroot"
> +                  "/sysroot" 
> +                  # /.rw-etc may be configured as a separate mount.
> +                  # Without the following line, you end up with a race condition between
> +                  # Binding to / (/sysroot)'s .rw-etc mount or the separate /.rw-etc (/sysroot/.rw-etc)
> +                  # mount.
> +                  "/sysroot/.rw-etc"

If you have `/sysroot/.rw-etc`, is `/sysroot` really needed anymore? `RequiresMountsFor` will add dependencies to **all** mount units needed
