From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Sun, 13 Jan 2019 23:09:47 +0000
Message-ID: <53878.c453874476@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-453874476
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The universal prefetch of #53436 is focused on providing a command line interface for all available fetchers within Nixpkgs, while my prefetch will just use the source as it is defined, i.e. can remain ignorant about what specific fetcher is being used.

They both have the same goal, to predetermine the hash of a source, but they have different interfaces that serve different use cases better. The TOFU use case should be easier with my prefetcher, because you just point to the package or its source and it will report the correct hash, instead of having to duplicate the arguments given to the fetcher on the command line. For example:

The universal prefetcher:
`nix-universal-prefetch fetchFromGitHub --owner samueldr --repo nix-universal-prefetch --rev v0.1.0`

My prefetcher:
`nix-prefetch nix-universal-prefetch`

However the universal prefetcher is a better fit when all this information is already available to you in your update script, then the new hash can already be determined, while my prefetcher would require the update script to first update the package with the new version information in order for it to determine the correct new hashes for the sources.
