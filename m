From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewindvm: init at 0.20.0
Date: Sun, 20 Dec 2026 02:14:11 +0000
Message-ID: <604425.rc4990972091@nixpkgs.nixlore.dev>
In-Reply-To: <604425.rc4984456825@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev> <604425.rc4984456825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425#discussion_r4990972091
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rewindvm/guest.nix b/pkgs/by-name/re/rewindvm/guest.nix
> @@ -0,0 +1,115 @@
> [...]
> +#
> +# The initramfs is laid out like the Nix build sandbox: /bin/sh is the
> +# sandbox shell, /etc/passwd and /etc/group name nixbld and nobody, and
> +# /build is the builder's home. The monitor appends one more archive at run
> +# time with the job to run. The archive is uncompressed, since the guest
> +# would only spend exits decompressing the archive. The hash of the
> +# initramfs is part of the id of every run, so the archive is reproducible:
> +# every file is owned by root with the same timestamp, in sorted order.

@Skyb0rg007 i stripped/simplified all of the comments.
