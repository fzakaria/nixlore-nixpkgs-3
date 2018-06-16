From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Sat, 16 Jun 2018 07:07:33 +0000
Message-ID: <41644.rc195896518@nixpkgs.nixlore.dev>
In-Reply-To: <41644.rc194247688@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev> <41644.rc194247688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#discussion_r195896518
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16882,6 +16882,10 @@ with pkgs;
>  
>    minikube = callPackage ../applications/networking/cluster/minikube {
>      inherit (darwin.apple_sdk.frameworks) vmnet;
> +    drivers = lib.optionals stdenv.isLinux [

I agree with @nlewo: Just add that package as you do now (with `docker-machine-kvm`) and internally create a list of supported drivers.

```nix
let
   drivers = filter (d: d != null) ([]
             ++ lib.optionals stdenv.isLinux [ docker-machine-kvm docker-machine-kvm2 ]
             ++ lib.optionals stdenv.isDarwn [ … ]
   );
in …
```
Note: I am not sure if the `null` filter is required here. Thought is that it will allow people to set inputs to `null` in their overrides and remove specific drivers if they do not want them to be available.

If you want to allow people to add packages (as drivers) that aren't specified within the `minikube` derivation: Add an extraDrivers argument that defaults to `[]` and add that to the list of drivers that are being assembled in the packages expression.
