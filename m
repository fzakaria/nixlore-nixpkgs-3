From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Pure nixos-rebuild mode that ignores current system state.
Date: Tue, 08 May 2018 10:18:22 +0000
Message-ID: <40066.c387355880@nixpkgs.nixlore.dev>
In-Reply-To: <40066@nixpkgs.nixlore.dev>
References: <40066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40066#issuecomment-387355880
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prototyped something like this a while ago using `--pure` mode. The idea is to build from a single Git repository containing a `system.nix` file, which uses `fetchGit` to fetch Nixpkgs and other dependencies. The hash of the top-level repo then uniquely identifies the configuration. 

`system.nix` looks like this:
```
let

  nixpkgs = fetchGit {
    url = https://github.com/NixOS/nixpkgs.git;
    ref = "release-17.09";
    rev = "d9a2891c32ee452a2cd701310040b660da0cc853";
  };

in

(import (nixpkgs + "/nixos") {
  configuration = ./configuration.nix;
  system = "x86_64-linux";
}).system
```
However, this is pretty verbose and having to update hashes of dependencies is annoying. It might be better to use Git externals.
