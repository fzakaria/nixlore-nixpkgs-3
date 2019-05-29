From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Make 'nesting.clone' work in NixOS tests
Date: Wed, 29 May 2019 06:13:10 +0000
Message-ID: <62069.rc288406795@nixpkgs.nixlore.dev>
In-Reply-To: <62069.patch.cbc45b5981f2@nixpkgs.nixlore.dev>
References: <62069@nixpkgs.nixlore.dev> <62069.patch.cbc45b5981f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62069#discussion_r288406795
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -32,14 +32,14 @@ rec {
>  
>      import ./eval-config.nix {
>        inherit system;
> -      modules = configurations ++
> +      modules = configurations++ extraConfigurations;

minor style: space missed in `configurations++`
