From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 13:41:46 +0000
Message-ID: <28228.r55966068@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#pullrequestreview-55966068
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I understand the use case. Now I think I might one alternative and/or an other proposal to offer.

Comments:
 - I like the idea that <nixpkgs-overlays> can be either a nix file, or a directory.
 - I do not like the idea of ~/.config/nixpkgs/overlay.nix , as this defeat the purpose of having overlays.

Alternative:
 - NixOS gives you the ability to set the environment variable, thus you could technically define from NixOS the NIX_PATH environment variable with the extra overlays.

Other proposal:
 - Overlay directories: list of overlays, or overlay directories.
 - Overlay: function with `self: super:`

`overlays` argument, `<nixpkgs-overlay>` are overlay directories. `~/.config/nixpkgs/overlays` is a (fs-)directory of overlay or overlay directories.

Thus you could have a single file in the ~/.config/nixpkgs/overlays/nixos-overlays.nix , which contains the list imported in NixOS.

What do you think?
