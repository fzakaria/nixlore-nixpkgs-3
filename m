From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can we make it easier to make a derivation with no source?
Date: Thu, 23 Feb 2017 04:18:18 +0000
Message-ID: <23099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23099
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you call `mkDerivation` without specifying `src` or `srcs`, it fails to build with

    variable $src or $srcs should point to the source

Sometimes I *want* to make a derivation that has no source, like if it only needs to combine things from other derivations.

I usually resort to

    src = builtins.filterSource (path: type: false) ./.;

Is there some more convenient way to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23099
