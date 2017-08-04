From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automate rustRegistry updates
Date: Fri, 04 Aug 2017 21:47:26 +0000
Message-ID: <14469.c320360451@nixpkgs.nixlore.dev>
In-Reply-To: <14469@nixpkgs.nixlore.dev>
References: <14469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14469#issuecomment-320360451
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this can be fixed with https://github.com/alexcrichton/cargo-local-registry

This would allow creating a local registry with only the package specified in a Cargo.toml file. This should be constant over time (and is verfiied by hashes) and would eliminate the need to have the registry package at all.

I might try to get it working but I'm not faimilar with the rust packaging and the tool itself has a number of dependencies which I would probably need to build manually to avoid a circular dependency.
