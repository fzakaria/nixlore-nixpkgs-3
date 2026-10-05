From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Mon, 05 Oct 2026 06:46:45 +0000
Message-ID: <570131.rc4181363102@nixpkgs.nixlore.dev>
In-Reply-To: <570131.rc4178345183@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.rc4178345183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r4181363102
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005064645.2pmqpZLckdkacYKigU7UINY3wyNXMPoURvw0RDOCGtY@z>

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

Ah, good point, removed
