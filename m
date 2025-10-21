From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools.runInLinuxImage doesn't work with keepBuildTree and directory src
Date: Tue, 21 Oct 2025 06:45:56 +0000
Message-ID: <51062.c3424965396@nixpkgs.nixlore.dev>
In-Reply-To: <51062@nixpkgs.nixlore.dev>
References: <51062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51062#issuecomment-3424965396
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OP repro is incomplete, so I made my own, but based on runInLinuxVM:

```nix
let
  pkgs = import ./. { };
in
with pkgs;
vmTools.runInLinuxVM
(
  hello.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
      # When this is enabled, unpacking the source fails:
      #
      #   tar: hello-2.12.2/src/hello.c: Cannot change ownership to uid 0, gid 0: Invalid argument
      keepBuildTree
    ];
  })
)
```

Tested on master branch today (956f93135fe922122893b9cba61b059bfaaeb891).

I'd say that's close enough to re-open.
