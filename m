From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monosat: Fix Python 3.8 build
Date: Tue, 03 Mar 2020 12:31:35 +0000
Message-ID: <81562.c593927053@nixpkgs.nixlore.dev>
In-Reply-To: <81562@nixpkgs.nixlore.dev>
References: <81562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81562#issuecomment-593927053
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh dear, the `fetchpatch` failed (wrong `sha256`) so it broke the builds: https://hydra.nixos.org/eval/1573587!

The way I had it building locally was that I ran `nix-prefetch-url` on the patch URL and used the hash produced by that. But this hash disagrees with the hash `fetchpatch` expects, so was this the wrong thing to do/is this expected behaviour?
