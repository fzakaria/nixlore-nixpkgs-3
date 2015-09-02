From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: fix meta.platforms vs. meta.hydraPlatforms logic in the generic builder
Date: Wed, 02 Sep 2015 14:58:12 +0000
Message-ID: <9608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9608
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The values for `meta.platforms` and `meta.hydraPlatforms` should be determined as follows:
1. `meta.platforms` defaults to `ghc.meta.platforms`. 
2. If a `platforms` argument is provided, then `meta.platforms` should be `platforms` intersected with `ghc.meta.platforms`.
3. `meta.hydraPlatforms` defaults to the value of `meta.platforms`.
4. If `hydraPlatforms' is provided, then`meta.hydraPlatforms`should be`hydraPlatforms`intersected with`meta.platforms`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9608
