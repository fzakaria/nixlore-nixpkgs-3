From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Placeholder for sha256s to avoid length check
Date: Thu, 28 Jun 2018 17:39:48 +0000
Message-ID: <42736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42736
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Often when writing a new nix expression I am faced with the need to make up with a valid `sha256` just to try evaluating the expression and pull the *real* hash from the resulting error. The hash validity check makes this unnecessarily cumbersome since I need to find a hash elsewhere and then modify it to ensure that a rebuild occurs.

I suggest that the hash attribute validation learn to accept a particular placeholder string (e.g. `!`) as a valid digest. This would remove a great deal of friction from the process of crafting an expression.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42736
