From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Fri, 03 Sep 2021 15:49:58 +0000
Message-ID: <86349.c912636683@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-912636683
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The approach from [#86349 (comment)](https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-624489806) worked for me (replacing `modSha256` by its successor `vendorSha256`):
> 
> ```nix
> {
>   kopia_unstable =
>     let
>       version = "ede09c15854ce74fde40603a6857ed3991ba666c";
>       src = nixos-2105.fetchFromGitHub {
>         owner = "kopia";
>         repo = "kopia";
>         rev = version;
>         sha256 = "0wdkwpsgmycbiq8dvng3d0ps5qp87b7k1xvw8rv2wk1qzrrp6d93";
>       };
>     in
>       (nixos-2105.callPackage "${nixos-2105.path}/pkgs/tools/backup/kopia" {
>         buildGoModule = args: nixos-2105.buildGoModule (args // {
>           vendorSha256 = "1idg6l9cnii6694kdmv9sc42c0bzk7pk67sdlglkaz52kg5hc6bd";
>           inherit src version;
>         });
>       });
> }
> ```

What about using `nixos-2105.kopia.override` instead of `nixos-2105.callPackage "${nixos-2105.path}/pkgs/tools/backup/kopia"`? This works when Nix is in restricted mode (in my case I was using flake).

Also Go 1.17 is already out, and [`latest`](https://github.com/tailscale/tailscale/commit/ec2b7c7da63ca1d0b9c128d381fcf63b65471999) Tailscale requires it so it makes sense to use `buildGoModule = args: (nixos-2105.buildGoModules.override { go = go_1_17; }) (args // { ... });` (waiting https://github.com/NixOS/nixpkgs/pull/127519 to merge, so we can ditch overriding Go in the first place)
