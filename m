From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Sun, 17 Oct 2021 22:58:48 +0000
Message-ID: <86349.c945210042@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-945210042
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original Comment
> > The approach from [#86349 (comment)](https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-624489806) worked for me (replacing `modSha256` by its successor `vendorSha256`):
> > ```nix
> > {
> >   kopia_unstable =
> >     let
> >       version = "ede09c15854ce74fde40603a6857ed3991ba666c";
> >       src = nixos-2105.fetchFromGitHub {
> >         owner = "kopia";
> >         repo = "kopia";
> >         rev = version;
> >         sha256 = "0wdkwpsgmycbiq8dvng3d0ps5qp87b7k1xvw8rv2wk1qzrrp6d93";
> >       };
> >     in
> >       (nixos-2105.callPackage "${nixos-2105.path}/pkgs/tools/backup/kopia" {
> >         buildGoModule = args: nixos-2105.buildGoModule (args // {
> >           vendorSha256 = "1idg6l9cnii6694kdmv9sc42c0bzk7pk67sdlglkaz52kg5hc6bd";
> >           inherit src version;
> >         });
> >       });
> > }
> > ```
>
> What about using `nixos-2105.kopia.override` instead of `nixos-2105.callPackage "${nixos-2105.path}/pkgs/tools/backup/kopia"`? This works when Nix is in restricted mode (in my case I was using flake).
>
> Also Go 1.17 is already out, and [`latest`](https://github.com/tailscale/tailscale/commit/ec2b7c7da63ca1d0b9c128d381fcf63b65471999) Tailscale requires it so it makes sense to use `buildGoModule = args: (nixos-2105.buildGoModules.override { go = go_1_17; }) (args // { ... });` (waiting #127519 to merge, so we can ditch overriding Go in the first place)

Stumbled across this comment after realizing I couldn't build tailscale, but before I realized that's what this comment was about (tailscale specifically)😂

Seems to work fine with `override`, and no wonder it was failing to build until I overrode the `go` version used.

Tailscale `1.16.0` Override
```nix
tailscaleLatest =
    let
      version = "1.16.0";
      src = pkgs.fetchFromGitHub {
        owner = "tailscale";
        repo = "tailscale";
        rev = "v${version}";
        sha256 = "sha256-wrC6bvC1f6SFY/SwVUW1+xuF1sk2jA9apMpo4jE2bFw=";
      };
    in
    (pkgs.tailscale.override rec {
      buildGoModule = args: pkgs.buildGoModule.override { go = pkgs.go_1_17; } (args // {
        inherit src version;
        vendorSha256 = "sha256-HJLT0CGUVzJZ56vS/v3FZ7svxyzZ+wlXvrC2MExTLM4=";
      });
    });
```
Thanks for the pointer on overriding `go` in `buildGoModule`, I had not dug into Tailscale changes that far and did not realize a new Go version was required 🤪
