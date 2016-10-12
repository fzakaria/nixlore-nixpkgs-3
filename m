From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage breaks with docker 1.12.1
Date: Wed, 12 Oct 2016 09:48:20 +0000
Message-ID: <19477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19477
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just updated my server to 16.09 which introduced docker 1.12.1 - the same dockerTools that worked fine before now fails with: 

```
ApplyLayer duplicates of file paths not supported stdout: {"layerSize":310}
```
### Steps to reproduce

This is the hard part - my problem occurs in an internal project that I cannot share. I am merging several layers and this worked just fine before but now fails with the above error. 
## Technical details
- System: 16.09pre-git (Flounder)
- Nix version: 1.11.4
- Nixpkgs version: "15.09.505.7adab11"

---

\cc @lethalman can you have a look at this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19477
