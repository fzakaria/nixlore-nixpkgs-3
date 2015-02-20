From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patch nix-prefetch-*?
Date: Fri, 20 Feb 2015 18:49:00 +0000
Message-ID: <6479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6479
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://github.com/NixOS/nixpkgs/pull/6376
Maybe it's a good idea to make `nix-prefetch-{hg,git}` show the date of the latest commit?
For git we can just do `git log -n 1 --pretty=format:"%ci" | sed 's/\([0-9-]\)\s.*/\1/g'`.
Because now it's going to be not that easy.

I think after that we can discuss how to properly name pkgs and document it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6479
