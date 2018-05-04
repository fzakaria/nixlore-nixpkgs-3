From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replaces "phases" attribute with "dontBuild", "dontConfigure", etc.
Date: Fri, 04 May 2018 02:30:11 +0000
Message-ID: <39958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39958
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used extensively in Nixpkgs,

```
phases = [ "unpackPhase" "installPhase" ];
```

It's much more preferred to do something like this:

```
dontConfigure = true;
dontBuild = true;
```

There may be a few legitimate uses of phases, but mostly they will just end up skipping phases that you actually want to run.

References: https://github.com/NixOS/nixpkgs/search?q=phases

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39958
