From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to clone private repos at evaluation time?
Date: Tue, 26 Jun 2018 11:31:41 +0000
Message-ID: <42608.c400274790@nixpkgs.nixlore.dev>
In-Reply-To: <42608@nixpkgs.nixlore.dev>
References: <42608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42608#issuecomment-400274790
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I found that `builtins.fetchGit` can do that at evaluation time; for example a file `test.nix`:
```nix
let
  pkgs = import <nixpkgs> {};

  my_private_repo_contents = (builtins.fetchGit {
    url = ssh://git@github.com/nh2/test-private;
    rev = "a6f338e0f9bedba33f74f605c298623ed19fb8e7";
  });
in
  pkgs.writeText "mytext" "${toString my_private_repo_contents}"
```
and I could build it with `nix-build test.nix`.

Here I write a very boring package/derivation that just writes the path to the checked out repo to a file. But you could also use it in a real package that has e.g. `src = my_private_repo_contents;`.

Note that for me, trying this the first time didn't work, it just hung forever. In `strace` I could see that it was hanging at a `git fetch` command into the `~/.cache/nix/git` directory. I solved this by just deleting this cache directory and running again.
