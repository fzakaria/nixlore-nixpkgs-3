From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move go & ruby dependencies into go-packages.nix & ruby-packages.nix
Date: Thu, 20 Dec 2018 22:29:31 +0000
Message-ID: <52595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52595
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now, we have lots of deps.nix (for go) & gemset.nix (for ruby). This takes up a lot of space and there appears to be at least some duplication. For instance "github.com/gorilla/websocket" is listed 14 times:

https://github.com/NixOS/nixpkgs/search?q=github.com%2Fgorilla%2Fwebsocket&unscoped_q=github.com%2Fgorilla%2Fwebsocket

Would it be possible to merge these into a ruby-packages.nix & go-packages.nix? We can keep the applications as their own files, but ideally we could avoid the duplication in the depencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52595
