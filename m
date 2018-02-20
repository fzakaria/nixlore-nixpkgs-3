From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 15:27:36 +0000
Message-ID: <20649.c367013641@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367013641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding their native dependencies manually is tedious. 

Yep, it is, but it is manageable, at least as long as we have say one version per package.

> dependencies should be defined in a toml file like here. Every package has it's own unique id (if it happens that multiple packages have the same name, it's not a problem, and renaming a package does not change much since the `uuid` stays the same)

That's interesting. So, that means we can translate every package and every version to a Nix expression of which the key is the `uuid`, and the value the derivation. Expressions can then refer to each other via the `uuid`. Furthermore, we could have a mapping of name to uuid corresponding to the latest or stable release. That basically allows including every package at every version in Nixpkgs, although it becomes unmanageable because of the earlier comment regarding native dependencies. Also, how will upstream deal with security issues? Using `uuid` to refer to dependencies is the same as using `git submodules`, or Python's `pip freeze` which should absolutely not be done for libraries.

> they said part of the idea was taken from nixos

Nix uses a hash for the outputs. Pkg3 uses them for the inputs, for which Nix uses variables.
