From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Sun, 28 Jun 2020 22:54:41 +0000
Message-ID: <82603.rc446708600@nixpkgs.nixlore.dev>
In-Reply-To: <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r446708600
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -10,123 +10,193 @@ in
> [...]
> +  config = let
> +    # Nix complains if you include a store hash in initrd path names, so
> +    # as an awful hack we drop the first character of the hash.
> +    initrdKeyPath = path: if isString path
> +      then path
> +      else let name = builtins.baseNameOf path; in
> +        builtins.unsafeDiscardStringContext ("/etc/ssh/" +
> +          substring 1 (stringLength name) name);

Why is this necessary? My testing with a NixOS test seems to indicate that store paths work fine without this. Only `builtins.unsafeDiscardStringContext` is needed because the path ends up in an attrset key.

Also, paths like `"${./some_file}"` are strings (`isString == true`) but still have context that needs to be removed, causing the current implementation to fail.
