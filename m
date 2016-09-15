From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fetchdir
Date: Thu, 15 Sep 2016 00:27:35 +0000
Message-ID: <18613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18613
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has two changes that closely build on each other.

First one is a refactor for an often copied list of `impureEnvVars`, which is also needed by the second change.

Second one is a new fetcher called `fetchdir`, that can grab upstream packages that come as http/ftp/… folders, based on wget.
Its functionality can be tested with this example:

``` nix
fetchdir {
    url = "https://userpages.uni-koblenz.de/~krienke/ftp/noarch/geteltorito/";
    sha256 = "0b98hfvbfhgi9sp1f3a2b3k90arzk1pzk4c6g63l1ra7jn6xm9x0";
    cut-dirs = 4;
}
```

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18613
base-commit: 56904d7c423f2b13b37fbd29f39bbb4b52bc7824
