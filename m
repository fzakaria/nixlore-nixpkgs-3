From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: how to get a Python packages set that uses an overriden interpreter?
Date: Wed, 11 Mar 2015 11:15:23 +0000
Message-ID: <6756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6756
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: I'd like to define a python environment with some predefined python packages from nixpkgs, but with a custom configured python (e.g. without tk to make the resulted closure more lightweight).
```
    with import <nixpkgs> {};

    python34.buildEnv.override {                                                    
        extraLibs = [ pkgs.python34Packages.pyramid ];
        ignoreCollisions = true;
    }
```
Question: How to override python34 so that it gets applied also to pkgs.python34Packages and how to disable tk in that override?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6756
