From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distgen: init at 1.3
Date: Tue, 25 Jun 2019 15:11:22 +0000
Message-ID: <63636.rc297241578@nixpkgs.nixlore.dev>
In-Reply-To: <63636.patch.195e30b74a20@nixpkgs.nixlore.dev>
References: <63636@nixpkgs.nixlore.dev> <63636.patch.195e30b74a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63636#discussion_r297241578
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1423,6 +1423,8 @@ in
>  
>    dislocker = callPackage ../tools/filesystems/dislocker { };
>  
> +  distgen = python3Packages.callPackage ../development/tools/distgen {};

This can't be easily overridden. Can you use `python3.pkgs` in the expression?
