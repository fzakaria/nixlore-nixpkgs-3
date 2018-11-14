From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: Add pkcs11 support for ssh agent
Date: Wed, 14 Nov 2018 12:05:10 +0000
Message-ID: <49755.rc233419835@nixpkgs.nixlore.dev>
In-Reply-To: <49755.rc233419536@nixpkgs.nixlore.dev>
References: <49755@nixpkgs.nixlore.dev> <49755.rc233419536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49755#discussion_r233419835
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -84,6 +84,21 @@ in
>          '';
>        };
>  
> +
> +      agentPkcs11Whitelist = mkOption {

They are not loaded. They're only whitelisted.  One always has to manually specify the path when invoking `ssh-add -s <path to .so here>` unfortunately. See the linked OpenSSH issue.
