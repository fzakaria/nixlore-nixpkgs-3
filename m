From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix doesn't wrap nix-prefetch-url
Date: Thu, 11 May 2017 21:25:25 +0000
Message-ID: <25718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25718
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Unlike other prefetchers like nix-prefetch-git, nix-prefetch-url lives in `nix` package. Therefore cabal2nix from the main package set fails if it gets a https://github.com… URL for example.


### Steps to reproduce
`cabal2nix https://github.com/qrilka/xlsx.git` in env without nix-prefetch-url

### Version
```
{
  "owner": "NixOS",
  "repo": "nixpkgs-channels",
  "rev": "09c91f5fea73746c2ea85b37834e7ec450923d18",
  "sha256": "1gxcz8hcq57b1gra91skqhcw2h9ifq9y3bgibhykfmszf0wmjsjv"
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25718
