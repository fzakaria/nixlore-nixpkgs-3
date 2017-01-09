From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Mon, 09 Jan 2017 21:45:37 +0000
Message-ID: <21734.c271417447@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271417447
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra as Rok said, the intent is to remove the need for manual editing of source infromation at all (in practice, this means copy/pasting from a `nix-prefetch-*`tool). And the separation of source code from the rest of the derivation is useful enough that there are more than 200 `src.nix` files in nixpkgs currently.

There's certainly nothing forcing maintainers to adopt this process, but _if_ you want to be able to automate the updating of sources, I don't see any way to allow that other than:

 - keeping that information in a separate machine-writeable file, or
 - have a script edit the .nix file in place to just replace the `src` attribute and leave all other modifications. This is surely possible, but much more risky (and hacky)
