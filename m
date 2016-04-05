From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automate rustRegistry updates
Date: Tue, 05 Apr 2016 16:42:13 +0000
Message-ID: <14469.c205888206@nixpkgs.nixlore.dev>
In-Reply-To: <14469@nixpkgs.nixlore.dev>
References: <14469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14469#issuecomment-205888206
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds good to me. 

I really like the way the rust infrastructure works in Nix relative to the other languages where you have to use Nix file generators, depsSha256 and then making Cargo deterministic is clever.

Specifically for how the script updates the crates index, perhaps this new Nix feature might be of some use: https://github.com/NixOS/nix/commit/06f29fa
I think that should let it prefetch directly based on the `fetchFromGitHub` call in `rust-packages.nix`.
But otherwise we can just figure out the correct URL and use nix-prefetch-url, then update the URL and SHA256 in `rust-packages.nix`

Here's some other things it could update (not necessarily in first implementation, but eventually):
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/melpa-generated.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/elpa-generated.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/node-packages-generated.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghcjs/node-packages-generated.nix
