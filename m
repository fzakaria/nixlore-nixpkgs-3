From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCE image: properly remove the temporary ssh host keys files/directory
Date: Sun, 03 Jun 2018 21:30:06 +0000
Message-ID: <41311.rc192603079@nixpkgs.nixlore.dev>
In-Reply-To: <41311.patch.1398d0c31283@nixpkgs.nixlore.dev>
References: <41311@nixpkgs.nixlore.dev> <41311.patch.1398d0c31283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41311#discussion_r192603079
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -253,11 +253,12 @@ in
> [...]
>                chmod 644 /etc/ssh/ssh_host_ed25519_key.pub
> +              rm $SSH_HOST_KEYS_DIR/*
>            else
>                echo "Setup of ssh host keys from http://metadata.google.internal/computeMetadata/v1/instance/attributes/ failed."
>                false
>            fi
> -          rm -f $SSH_HOST_KEYS_DIR
> +          rm -r $SSH_HOST_KEYS_DIR

let's make this `rm -rf` to prevent error messages and prompts.
