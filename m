From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Mon, 05 Oct 2026 08:31:44 +0000
Message-ID: <570131.rc4182075745@nixpkgs.nixlore.dev>
In-Reply-To: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r4182075745
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005083144.9b50lufwdqldLnKvFZDuAKIMIxk1TytVuH0UYCKF1cQ@z>

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -140,7 +140,11 @@
>                unitConfig = {
>                  DefaultDependencies = false;
>                  RequiresMountsFor = [
> -                  "/sysroot"
> +                  # /.rw-etc may be configured as a separate mount.
> +                  # Without the following line, you end up with a race condition between
> +                  # Binding to / (/sysroot)'s .rw-etc mount or the separate /.rw-etc (/sysroot/.rw-etc)
> +                  # mount.

```suggestion
                  # binding to the mountpoint or to the directory in /sysroot.
```
