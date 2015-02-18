From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hsetroot: fix shared library error
Date: Wed, 18 Feb 2015 23:45:39 +0000
Message-ID: <6445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6445
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current expression for `hsetroot` results in a binary which fails to set the background and instead returns the following error: 

```
hsetroot: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```

This PR fixes the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6445
base-commit: 9775f462b768c7dd39c8f002b0604bc654b64488
