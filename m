From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: don't accept ssh-dss keys
Date: Tue, 07 Apr 2020 13:37:58 +0000
Message-ID: <84602.rc404815187@nixpkgs.nixlore.dev>
In-Reply-To: <84602.rc404813788@nixpkgs.nixlore.dev>
References: <84602@nixpkgs.nixlore.dev> <84602.rc404813788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84602#discussion_r404815187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -75,9 +72,7 @@ in
>  
>        hostKeyAlgorithms = mkOption {
>          type = types.listOf types.str;
> -        default = [
> -          "+ssh-dss"

I don’t think it does, because as I posted above, a previous commit removed the patch that made this work in the first place.
