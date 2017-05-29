From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Mon, 29 May 2017 20:14:20 +0000
Message-ID: <26214.rc118982096@nixpkgs.nixlore.dev>
In-Reply-To: <26214.rc118977920@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev> <26214.rc118977920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#discussion_r118982096
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -191,56 +191,6 @@ in
>      };
>    };
>  
> -  # TODO: remove this
> -  systemd.services.fetch-ssh-keys =
> -    { description = "Fetch host keys and authorized_keys for root user";

The google-accounts-daemon also scans for the SSH keys, but creates individual accounts per SSH key owner (with passwordless sudo). The root account isn't directly accessible through SSH anymore.
