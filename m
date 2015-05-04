From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 04 May 2015 13:12:49 +0000
Message-ID: <7659.c98701503@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-98701503
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra hmm okay, I think I buy the separation of the channels, but I'm still not sure why they need to have distinct structures. Why `nixos.pkgs` vs `nixpkgs`? It seems like There could be two (or three) distinct channels server-side (with different update criteria) that exist locally (NixOS would follow the `nixos-*` channels, other OSes would follow the other channels) with the same name and structure, which would then let us say easily that "nix-env -iA pkgs.git` will work regardless of your system. I'm really just trying to avoid "branching" in our documentation/intuition.
