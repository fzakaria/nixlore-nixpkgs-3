From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Wed, 16 Dec 2020 22:28:40 +0000
Message-ID: <85073.rc544668852@nixpkgs.nixlore.dev>
In-Reply-To: <85073.patch.870fa77ff6ee@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev> <85073.patch.870fa77ff6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#discussion_r544668852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -301,8 +301,20 @@ in
>              unitConfig.DefaultDependencies = false; # needed to prevent a cycle
>              serviceConfig.Type = "oneshot";
>            };
> -
> -      in listToAttrs (map formatDevice (filter (fs: fs.autoFormat) fileSystems));
> +      in listToAttrs (map formatDevice (filter (fs: fs.autoFormat) fileSystems)) // {
> +        # Mount /sys/fs/pstore for evacuating panic logs and crashdumps from persistent storage onto the disk using systemd-pstore.
> +        # This cannot be done with the other special filesystems because the pstore module is not loaded at that point.

Can you add another comment line explaining this is usually set up by systemd in initrd, so we know we can remove it?
