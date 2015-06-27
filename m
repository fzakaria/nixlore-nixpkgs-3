From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Sat, 27 Jun 2015 16:38:52 +0000
Message-ID: <8291.c116098189@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-116098189
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the `nix-prefetch-git` script, it appears that what is going on here is:
1.) If you specify an incomplete revision, it has to clone the repo normally first, no --depth trickery, so the gcode bug isn't hit.
2.) If you do a deep clone of the repo, it assumes you wants the history, and so doesn't gc it, resulting in a changed hash.

I changed it to your version and have pushed. Hopefully there aren't too many hosts that don't support shallow cloning, or we may need to talk to the prefetch-git people about yet another option (e.g. deep clone, but still gc the repo before hashing).
