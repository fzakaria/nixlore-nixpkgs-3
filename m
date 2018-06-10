From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Sun, 10 Jun 2018 21:34:31 +0000
Message-ID: <41644.rc194271151@nixpkgs.nixlore.dev>
In-Reply-To: <41644.rc194247688@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev> <41644.rc194247688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#discussion_r194271151
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16882,6 +16882,10 @@ with pkgs;
>  
>    minikube = callPackage ../applications/networking/cluster/minikube {
>      inherit (darwin.apple_sdk.frameworks) vmnet;
> +    drivers = lib.optionals stdenv.isLinux [

How would I do this cleanly? This comes to mind:

```nix
{ stdenv, buildGoPackage, fetchFromGitHub, fetchurl, go-bindata, libvirt, qemu
, gpgme, makeWrapper, hostPlatform, vmnet, python, pkgconfig
, pkgs, drivers ? stdenv.lib.optionals stdenv.isLinux [ pkgs.docker-machine-kvm pkgs.docker-machine-kvm2 ]
}:
```

But I don't like adding a `pkgs` argument. Or do I do something like:

```nix
{ stdenv, buildGoPackage, fetchFromGitHub, fetchurl, go-bindata, libvirt, qemu
, gpgme, makeWrapper, hostPlatform, vmnet, python, pkgconfig
, kvmDriver ? stdenv.isLinux, docker-machine-kvm
, kvm2Driver ? stdenv.isLinux, docker-machine-kvm2
}:
```

and handle those specifically in `binPath`?
