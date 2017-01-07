From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sat, 07 Jan 2017 21:38:43 +0000
Message-ID: <21734.r15612707@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#pullrequestreview-15612707
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i'm 👎 for this PR since for 2 reasons

1. there is very little value if there is a script that just calculates hash of the changed revision. you still need to figure out manually which is the new revision.

2. none of the update scripts are that generic as described here. example: when ``fetchFromGitHub`` is used you also need to know which *update policy* you would follow. should you follow the master branch, some other branch, etc...

----

~20 days we added an ``updateScript`` to the ``nixpkgs`` (https://github.com/NixOS/nixpkgs/commit/56cb5b7609f97e07bf4633ba5d59d230193a0248) which lets you run ``updateScript`` for any expression that has ``updateScript`` defined. and i understand why you don't know about it, since it isn't yet used in many places (only 7 package use it).

here is what i would propose.
```nix
let
  src = fromGitHub { # <- this is the helper method that needs to be written to make this magic happen.
    owner = "NixOS";
    repo = "nixpkgs";
    branch = "master";  # <- this the branch we follow for updates
    path = "src.json";  # <- this is the file which we write/read source information to
  };
in stdenv.mkDerivation {
  name = "blabla";
  inherit src;
  passthru.updateScript = src.updateScript; # <- we can make this line obsolete but i though it would be nice show how everything works together with current updateScript solution
}
```
