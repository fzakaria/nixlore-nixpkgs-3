From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monosat: Fix builds broken by #81562
Date: Tue, 03 Mar 2020 19:02:07 +0000
Message-ID: <81638.c594113571@nixpkgs.nixlore.dev>
In-Reply-To: <81638@nixpkgs.nixlore.dev>
References: <81638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81638#issuecomment-594113571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchpatch is special in that it does normalization before adding the patch to the store, never use nix-prefetch-url with it, or if you do, ensure to "invalidate" it and ensure you get the right hash.
