From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] release-lib: Cache cross nixpkgs evals too, and other fixes
Date: Sat, 03 Nov 2018 12:17:17 +0000
Message-ID: <49565.c435583397@nixpkgs.nixlore.dev>
In-Reply-To: <49565@nixpkgs.nixlore.dev>
References: <49565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49565#issuecomment-435583397
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the https://hydra.nixos.org/jobset/nixpkgs/haskell-updates job. It's evaluation is driven by  https://github.com/peti/ci/blob/master/haskell-nixpkgs.nix which has worked fine for years, but now I'm getting plenty of evaluation errors:

~~~
error: while evaluating 'setAttrByPath' at /home/simons/.nix-defexpr/lib/attrsets.nix:57:29, called from /home/simons/.nix-defexpr/lib/attrsets.nix:60:41:
while evaluating 'getAttrFromPath' at /home/simons/.nix-defexpr/lib/attrsets.nix:73:31, called from /home/simons/src/ci/haskell-nixpkgs.nix:28:72:
while evaluating 'attrByPath' at /home/simons/.nix-defexpr/lib/attrsets.nix:24:35, called from /home/simons/.nix-defexpr/lib/attrsets.nix:75:8:
value is a function while a set was expected, at /home/simons/.nix-defexpr/pkgs/top-level/release-lib.nix:12:6
~~~
