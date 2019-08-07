From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 16:45:16 +0000
Message-ID: <66274.rc311654931@nixpkgs.nixlore.dev>
In-Reply-To: <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311654931
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -339,9 +404,29 @@ in {
>        };
>  
>        initialRootPassword = mkOption {

I think `password` options don't provide much value, even for testing. Were a `passwordFile` option to document how easy it is to write something like `passwordFile = pkgs.writeText "insecure-password.txt" "just-for-testing";` I think that should be sufficient.

That being said, I have no idea how popular/unpopular my idea is :man_shrugging:
