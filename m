From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Sun, 10 Jun 2018 06:58:13 +0000
Message-ID: <41644.rc194247688@nixpkgs.nixlore.dev>
In-Reply-To: <41644.r127387388@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev> <41644.r127387388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#discussion_r194247688
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16882,6 +16882,10 @@ with pkgs;
>  
>    minikube = callPackage ../applications/networking/cluster/minikube {
>      inherit (darwin.apple_sdk.frameworks) vmnet;
> +    drivers = lib.optionals stdenv.isLinux [

Could you move this in the argument definition in order to reduce the size of `all-packages.nix`?
