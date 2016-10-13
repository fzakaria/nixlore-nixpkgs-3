From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: r-modules/generate-shell.nix is missing wget
Date: Thu, 13 Oct 2016 20:46:17 +0000
Message-ID: <19530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19530
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nix-shell --pure generate-shell.nix` and then `Rscript generate-r-packages.R cran  > cran-packages.nix.new`

Results in a lot of 

```
sh: wget: command not found
sh: wget: command not found
sh: wget: command not found
sh: wget: command not found
sh: wget: command not found
```

The solution is to include `wget` in the `nativeBuildInputs`. I'll take care of this soon!
### Steps to reproduce

Given above
## Technical details
- System: 17.03.git.ecb596b (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19530
