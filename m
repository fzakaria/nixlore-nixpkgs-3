From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixed-output derivation produced path XXX instead of the expected hash YYY for fetchFromGithub
Date: Sat, 02 Jun 2018 00:37:13 +0000
Message-ID: <41374.c394042688@nixpkgs.nixlore.dev>
In-Reply-To: <41374@nixpkgs.nixlore.dev>
References: <41374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41374#issuecomment-394042688
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When instantiating a fixed output derivation, Nix computes its store path (`/nix/store/{storehash}-{name}`), and if this path does not exist, it builds it and verifies that the actual sha256 of the contents matches the specified sha256. The `storehash` part of the store path depends on its `name` and `sha256`, but it does not depend on other arguments to `fetchFromGithub` (such as `repo` or `rev`). This is conceptually right since different repos and revs can have the same content, but this also lets you change `rev` and miss that you should change `sha256` too. If you really want to prevent this, you can include `rev` in `name` like this:
```
    src = fetchFromGitHub rec {
      name = "github-${owner}-${repo}-${rev}";
      owner = "nh2";
      repo = "bup";
      rev = "5170c3fde72d45ddcf4e1d657e2788f7b4560831";
      sha256 = "0401067152dx9z878d4l6dryy7f611g2bm8rq4dyn366w6c9yrcb";
    };
```
