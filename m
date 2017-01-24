From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install ssh permitroot
Date: Tue, 24 Jan 2017 10:46:26 +0000
Message-ID: <22076.rc97518896@nixpkgs.nixlore.dev>
In-Reply-To: <22076.patch.be8079e5e7e6@nixpkgs.nixlore.dev>
References: <22076@nixpkgs.nixlore.dev> <22076.patch.be8079e5e7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22076#discussion_r97518896
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -45,8 +45,13 @@ with lib;
> [...]
>  
> -    # Allow sshd to be started manually through "start sshd".
> -    services.openssh.enable = true;
> +    # Allow sshd to be started manually through "systemctl start sshd".
> +    services.openssh = {
> +      enable = true;
> +      # Allow password login to the installation, if the user sets a password via "passwd"
> +      # It is save as root doesn't have a password by default and SSH is disabled by default

`save` -> `safe`.
