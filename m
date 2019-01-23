From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Wed, 23 Jan 2019 20:39:49 +0000
Message-ID: <35364.rc250363387@nixpkgs.nixlore.dev>
In-Reply-To: <35364.patch.266e084ff618@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev> <35364.patch.266e084ff618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#discussion_r250363387
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -12,7 +13,13 @@ sub atomicSymlink {
> [...]
> -    symlink $source, $tmp or return 0;
> +    # Create relative symlinks, so that the links can be followed if
> +    # the NixOS installation is not mounted as filesystem root.
> +    # Absolute symlinks violate the os-release format
> +    # at https://www.freedesktop.org/software/systemd/man/os-release.html
> +    # and break e.g. systemd-nspawn and os-prober.
> +    my $rel = File::Spec->abs2rel($source, dirname $target);
> +    symlink $rel, $tmp or return 0;

This is wrong. This works for system
```
$ ls -ld /etc/static
lrwxrwxrwx 1 root root 53 січ 23 21:27 /etc/static -> ../nix/store/23r7mdcbqh5h7rfvdzifcygjfp9f5kyd-etc/etc
```
But fails for container:
```
# ls -ld /var/lib/containers/db2/etc/static
lrwxrwxrwx 1 root root   53 Jan 23 15:07 /var/lib/containers/db2/etc/static -> ../nix/store/c7xn0a16907d2mi3kyidina9hg3r9nh4-etc/etc
```
That symlink doesn't resolve for container, when viewed from host
