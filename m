From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs.nix-info -c nix-info -m: Assertion `size_ < capacity_' failed
Date: Tue, 19 Nov 2019 01:13:46 +0000
Message-ID: <72034.c555285345@nixpkgs.nixlore.dev>
In-Reply-To: <72034@nixpkgs.nixlore.dev>
References: <72034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72034#issuecomment-555285345
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my own laptop's behavior, I believe this is NixOS/nix#3140. It appears that has been fixed in nix itself but a new release has not been generated & pulled into nixpkgs.  The workaround for running `nix-info` is to use `nix-shell`:
```
nix-shell -p  'nix-info' --run 'nix-info -m' '<nixpkgs>'
```
The nixpkgs manual has a significant number of examples that use `nix run` which currently fail on nixos-unstable for anyone that has more than one channel configured for whatever reason. That will remain the case until a version of nix with the fix is released and incorporated into nixpkgs. Perhaps we should track that in this bug or create a new bug to track it?
