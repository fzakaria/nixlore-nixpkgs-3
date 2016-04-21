From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 16.03 regression - "Page not found" in browsers when `networking.useNetworkd` active
Date: Thu, 21 Apr 2016 02:50:08 +0000
Message-ID: <14861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14861
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was using it when on _nixos 15.09_ and I could navigate without any problems.

As soon as I updated to _nixos 16.03_, both chromium and firefox are often returning
"Page not found" errors, pages without css or with partial css.
### Steps to reproduce
-  `networking.useNetworkd = true`
-  Start firefox or chromium.
-  Search the "test" keyword using google or any other search engine (you're lucky
  if you can do this).
-  Attempt to open returned search result one by one.
-  At some point, your browser will return the "Page not found" error.
### How to avoid the problem

Available solutions are:
1. `networking.useNetworkd = false`.
2. Revert to nixos _15.09_.
## Technical details
- System: nixos 16.03
- Nix version: irrelevant
- Nixpkgs version: latest of nixos 16.03 branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14861
