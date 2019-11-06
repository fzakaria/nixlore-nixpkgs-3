From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: name interpolation don't work in emscripten-packages.nix
Date: Wed, 06 Nov 2019 16:48:45 +0000
Message-ID: <72907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72907
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the new scheme with pname and version, but it fails here.

```
  xmlmirror = pkgs.buildEmscriptenPackage rec {
    pname = "xmlmirror";
    version = "unstable-2016-06-05";
```

`error: undefined variable 'name' at /home/davidak/code/nixpkgs/pkgs/top-level/emscripten-packages.nix:117:29`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72907
