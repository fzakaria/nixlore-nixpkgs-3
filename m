From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Thu, 22 Aug 2019 16:14:27 +0000
Message-ID: <66978.c523973769@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-523973769
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, there are some valid points to testing here:
1. Since this all needs to be explicitly imported by path, I'm not sure if there's currently anything that even tests if the files evaluate? It's presumably not checking if they're valid nix expressions let alone valid in the context of a nixos system configuration.
    - (for all I know this assumption is incorrect and some magic test walks the module tree to import every file it finds?)
2. Nixops at some point will [probably want a reachable http endpoint to download the image from](https://github.com/NixOS/nixops/issues/1017#issuecomment-483665975), so a long-term goal may be to add image generation+hosting to a release.nix at some point?

So I imagine something that builds the image (or at least computing the `outPath` of one) would be nice. Not sure of the impact of adding a test that depends on an entire nixos base image though, for all I know it may trigger a new build for every new nixpkgs commit and that may be overkill? I'm not familiar with nixos testing strategies.

Testing the services themselves via mocking the metadata network service or something similar seems like overkill, however, so yes; I agree that integration tests make more sense to run against DO via nixops.
