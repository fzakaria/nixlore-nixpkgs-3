From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Thu, 31 Aug 2017 08:04:10 +0000
Message-ID: <28777.rc136270336@nixpkgs.nixlore.dev>
In-Reply-To: <28777.patch.186c120bed6b@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev> <28777.patch.186c120bed6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#discussion_r136270336
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -102,16 +102,37 @@ fi
> [...]
> +# set up by a previous nixos-install invocation. In that case we set up some remaining bind mounts and
> +# exec the requested command, skipping the rest of the installation procedure.
> +if [ -n "$runChroot" ]; then
> +    mount -t tmpfs -o "mode=0755" none $mountPoint/run
> +    rm -rf $mountPoint/var/run
> +    ln -s /run $mountPoint/var/run
> +    for f in /etc/resolv.conf /etc/hosts; do rm -f $mountPoint/$f; [ -f "$f" ] && cp -Lf $f $mountPoint/etc/; done
> +    for f in /etc/passwd /etc/group;      do touch $mountPoint/$f; [ -f "$f" ] && mount --rbind -o ro $f $mountPoint/$f; done

This line means that you cannot chroot into the new installation, and use `passwd` to setup passwords, right?
