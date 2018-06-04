From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCE image: properly remove the temporary ssh host keys files/directory
Date: Mon, 04 Jun 2018 09:16:50 +0000
Message-ID: <41311.rc192674997@nixpkgs.nixlore.dev>
In-Reply-To: <41311.rc192603079@nixpkgs.nixlore.dev>
References: <41311@nixpkgs.nixlore.dev> <41311.rc192603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41311#discussion_r192674997
X-GitHub-Login: AmineChikhaoui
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

@xeji yeah I kinda try avoiding rm -rf's in general in case something unexpected happens but this should be fine so I'll change it. Thanks
