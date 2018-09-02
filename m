From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/accountservice: Don't restart account-daemon on upgrades
Date: Sun, 02 Sep 2018 08:54:37 +0000
Message-ID: <45936.rc214533412@nixpkgs.nixlore.dev>
In-Reply-To: <45936.patch.c950a88f9ed1@nixpkgs.nixlore.dev>
References: <45936@nixpkgs.nixlore.dev> <45936.patch.c950a88f9ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45936#discussion_r214533412
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
> @@ -11,6 +11,7 @@ with lib;
>    options = {
>  
>      services.accounts-daemon = {
> +      restartIfChanged = false;

Looks like this breaks eval because it belongs in the implementation (config below), not the options.
