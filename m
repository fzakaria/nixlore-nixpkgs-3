From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 04 Jun 2018 07:05:38 +0000
Message-ID: <40013.c394254761@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394254761
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more investigation, I've discovered that the main reason this is hitting taffybar so badly has to do with the fact that it has an hsc file.

The hsc file is actually handled by a separate binary hsc2hs, which does no deduplication of the include flags at all.

It is now possible to build taffybar using stack in nix. I haven't looked in to building it the proper nix way, but I suspect that the issue might be gone now as well. Worth some investigation.
