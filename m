From: "goetzst" <goetzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak3 selectors missing
Date: Tue, 20 Sep 2016 01:24:57 +0000
Message-ID: <18772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18772
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that the nix selectors for the teamspeak client and sever have gone missing.
### Steps to reproduce

(~/workspace/nixpkgs is the upstream master of NixOS/nixpkgs)
nix-env -f ~/workspace/nixpkgs -u teamspeak_client (judging from pkgs/top-level/all-packages this should be the selector)
error: selector ‘teamspeak_client’ matches no derivations

nix-env -f ~/workspace/nixpkgs -qaP --description '*' | grep teamspeak
no output

same results when using channels/nixos-unstable

output when using channels//nixos-16.03:
nix-env -qaP --description '*' | grep teamspeak
nixos.teamspeak_client  teamspeak-client-3.0.18.2 The TeamSpeak voice communication too
## Technical details
- System: 16.09pre88185.52a875f (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "17.03pre91382.642a428"/"16.03.1299.a8e0739"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18772
