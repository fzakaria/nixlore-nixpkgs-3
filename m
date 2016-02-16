From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rewriting Hashes in replaceDependency should prefer to run locally.
Date: Tue, 16 Feb 2016 21:51:46 +0000
Message-ID: <13056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13056
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when distributed builds enabled each derivation is uploaded to the remote server to have their hashes rewritten.

Within pkgs/build-support/replace-dependency.nix the 'replaceHashes; derivation should be marked in such a way so that the replacement is done locally for those people who have enabled distributed builds.  I believe there is a simple way to do this, but I need to look up how it is done.

@shlevy I've assigned myself this issue, but you might also be interested in fixing it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13056
