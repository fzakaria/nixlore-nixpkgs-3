From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Sun, 28 Jun 2020 23:21:39 +0000
Message-ID: <82603.rc446711249@nixpkgs.nixlore.dev>
In-Reply-To: <82603.rc446708600@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.rc446708600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r446711249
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

For context: https://github.com/NixOS/nixpkgs/pull/91744
