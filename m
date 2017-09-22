From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Fri, 22 Sep 2017 08:05:31 +0000
Message-ID: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you were to try to package up cling independent of the root framework, the manual instructions listed here: https://root.cern.ch/cling-build-instructions indicate multiple git repositories that must be fetched and composed together imperatively.

How would one write a nix expression to do this?

One way might be to write multiple nix expressions, one for each src url. With the final one imperatively doing symlinks to construct the expected FS structure, and then running cmake. But is there a way to bring in multiple external sources in a single nix expression? How would this relate to the `stdenv.mkDerivation` `src` attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29661
