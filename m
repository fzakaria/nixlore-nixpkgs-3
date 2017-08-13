From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:10:37 +0000
Message-ID: <28228.c322067768@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322067768
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also note that nix files that evaluate to lists are going to be awkward for tools no matter where they are - in your alternate suggestion, what does the tool do with such a file in overlays? It seems just as stuck as if it were in overlays.nix.

You consider the aggregate as a single unit, which can be installed/removed.  For example nixpkgs-mozilla repository would benefit from becoming such aggregate in the future, instead of doing complex work-around to redo the extend logic for such aggregation of overlays.
