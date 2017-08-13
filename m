From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 17:16:44 +0000
Message-ID: <28228.c322054451@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322054451
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that this is nicer to have `<nixpkgs-overlays>` take precedence.

The problem I see with the introduction of the `overlay.nix` file, is that `<nixpkgs-overlays>` was made to be able to just have another directory and use it as a replacement.  Having both sources, i-e overlay.nix and overlay directory, implies that one cannot replace one directory by just another directory with `<nixpkgs-overlays>`.

Thus, maybe, instead of merging them, we should make them exclusive, in a way that we get an error if both the `overlay.nix` file, and the `overlay` directory are present at the same time.
