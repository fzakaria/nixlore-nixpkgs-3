From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Tue, 05 May 2015 18:17:47 +0000
Message-ID: <7659.c99164743@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-99164743
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat to expand on my last message, the point is that the `nixos.org/channels/nixos-unstable` and `nixos.org/channels/nixos-14.12`, etc. serve up `nixexprs.tar.bz2` files that contain a different top-level expression than the `nixos.org/channels/nixpkgs-unstable` channel does. The `nixos-*` channels have a `pkgs` attribute that contains roughly what the `nixpkgs-unstable` channel contains.

By convention, people add local named channels called `nixos` pointing at the `nixos-*` server-side channels, and then type things like `nix-env -iA nixos.pkgs.git` to get at the equivalent of `nixpkgs.git`. I'm proposing giving the `nixexprs.tar.bz2` in the `nixos-*` channels the same exact contents as the one in the `nixpkgs-unstable` channel. To support the old convention of referring to `nixos.pkgs.git`, I would add `pkgs` attribute to the top-level `nixpkgs` that refers back to itself with a warning message.

I _think_ this will result in a fairly smooth transition, along with warnings to move away from the `nixos.pkgs` convention. Am I missing something?
