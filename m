From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option intermittently fails
Date: Wed, 29 Jan 2020 00:49:07 +0000
Message-ID: <78705.c579542777@nixpkgs.nixlore.dev>
In-Reply-To: <78705@nixpkgs.nixlore.dev>
References: <78705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78705#issuecomment-579542777
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, yup, I see that. I ran `nixos-option services.xserver` 1000 times and got:

976 Normal output
 13 An empty attribute list with no indication that anything went wrong!
 11 The error you mention

There's a new, rewritten-from-scratch nixos-option on the unstable branch that will go out with the 20.03 release.  The new implementation does not have this problem.  I ran it 1000 times and got:

992 Normal output
   8 The note `waiting for lock on '/home/username/.cache/nix/....` followed by normal output

I don't think it makes sense to try to fix this problem in the old version with the new version expected to be released so soon, and usable now from the unstable channel.  Sorry.  :(

Here is an example of how to use the new version transiently:

`$(nix-build '<nixpkgs/nixos>' -A config.system.build.nixos-option -I nixpkgs=https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz)/bin/nixos-option services.xserver`

And here's an example overlay that would allow one to "install" the new version with `nix-env -iA nixos.new-nixos-option`:
```
# in ~/.config/nixpkgs/overlays/new-nixos-option.nix
let
  unstable = builtins.fetchGit {
    url = "https://github.com/NixOS/nixpkgs.git";
    ref = "master";
    rev = "9300e2038d15b1f9639e119e26d6f4b7e523d56f";
  };
in self: super: {
  new-nixos-option = (import unstable { }).callPackage
    "${unstable}/nixos/modules/installer/tools/nixos-option" { };
}
```
(Remember to undo this (`nix-env --uninstall nixos-option` and remove the overlay file) after the 20.03 release so you don't get stuck on this version of nixos-option forever.  :)
