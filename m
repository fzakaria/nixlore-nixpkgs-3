From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git --leave-dotGit not deterministic?
Date: Fri, 18 Nov 2016 11:26:40 +0000
Message-ID: <20521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20521
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occasionally I notice that the resulting sha256 hash of:

```
nix-prefetch-git --leave-dotGit https://github.com/NixOS/nixpkgs.git c859ea0821644f4edc64ec4abe6bc2c36fa5b1eb
```

is different across invocations. Could this be explained by `nix-prefetch-git` not properly making the `.git` directory deterministic which happens [here](  https://github.com/NixOS/nixpkgs/blob/release-16.09/pkgs/build-support/fetchgit/nix-prefetch-git#L237)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20521
