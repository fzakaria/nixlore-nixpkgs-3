From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 16:44:45 +0000
Message-ID: <572500.rc4238389533@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4238389533
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010164445.-DI6W2ApxzWZnI7zmYprzYVxS4TwT4NETgXcJtKJacU@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +31,67 @@ let
> [...]
>  
>    makeFlags = [
>      "PREFIX=${placeholder "out"}"
> -    "DEFAULT_HYPERVISOR=qemu"
> -    "HYPERVISORS=qemu"
> +    "BINDIR=${placeholder "out"}/bin"
> +    "HYPERVISOR=qemu"
> +    "LIBC=gnu"

The Makefile defaults to the musl target (`x86_64-unknown-linux-musl`), whose standard library isn't available in nixpkgs' `rustc`, so build for the gnu target instead.
