From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCE image: properly remove the temporary ssh host keys files/directory
Date: Sun, 03 Jun 2018 21:29:29 +0000
Message-ID: <41311.rc192603062@nixpkgs.nixlore.dev>
In-Reply-To: <41311.patch.1398d0c31283@nixpkgs.nixlore.dev>
References: <41311@nixpkgs.nixlore.dev> <41311.patch.1398d0c31283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41311#discussion_r192603062
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -253,11 +253,12 @@ in
>                mv -f $SSH_HOST_KEYS_DIR/ssh_host_ed25519_key* /etc/ssh/
>                chmod 600 /etc/ssh/ssh_host_ed25519_key
>                chmod 644 /etc/ssh/ssh_host_ed25519_key.pub
> +              rm $SSH_HOST_KEYS_DIR/*

This line looks redundant since you  `rm -r $SSH_HOST_KEYS_DIR`  below anyway.
