From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nixpkgs-overlays> unusable in NixOS but still causes errors
Date: Sun, 16 Apr 2017 10:37:33 +0000
Message-ID: <24907.c294345017@nixpkgs.nixlore.dev>
In-Reply-To: <24907@nixpkgs.nixlore.dev>
References: <24907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24907#issuecomment-294345017
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this were not for the `<nixpkgs-overlays>`, this would be expected because the user configuration should not influence the system configuration, and overlays should be set with the [nixpkgs.overlays](nixos.org/nixos/options.html#nixpkgs+overlays) option.

I honestly don't know if this is a desirable feature to consider `<nixpkgs-overlays>` in the `configuration.nix` file, as this would imply that we no longer have a single source of truth.

I would personally be against adding this feature, and fix the documentation to explicitly state so, and potentially add supports for adding a path as argument to [nixpkgs.overlays](nixos.org/nixos/options.html#nixpkgs+overlays) option such as that one can do:
```nix
{ nixpkgs.overlays = <nixpkgs-overlays>; }
```
@edolstra , any thoughts on that?
