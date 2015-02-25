From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: use of "lib64" in the generic builder broken
Date: Wed, 25 Feb 2015 14:08:24 +0000
Message-ID: <6564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6564
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic builder adds both `lib` and `lib64` into the search path if the latter directory exists. This breaks 64 bit builds, of `cuda`, because the 32 bit variants of the libraries are found first. The least we can do is to specify `lib64` first. To be honest, though, trying to support `lib64` generically is probably a mistake in the first place. Instead, packages that utilitze this rare feature ought to be configured explicitly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6564
