From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 06:37:50 +0000
Message-ID: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti In using `callHackage` I found that when trying to deploy my derivation to a tiny GCE machine via nixops, the deployment would start running build steps on the remote server. Even though, during a build, pulling all-cabal-hashes is safe (albeit, slow and somewhat annoying), it is far more troublesome during deploys. The non-determinism means I can't rely entirely on my local cache to supply the closure for my deploy. Since I'm running macOS as my host, it's especially critical to me that my local cache be 100% sufficient to deploy the server. All that said, I'm new to nix and nixops so I might be missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20012
