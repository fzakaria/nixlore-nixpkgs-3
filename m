From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] buildPythonPackage/buildPythonApplication no longer provides pip nor other CLI executables in buildInputs or propagatedBuildInputs
Date: Fri, 26 Apr 2019 05:17:41 +0000
Message-ID: <60243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60243
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upgrading to using 19.03, nix-shells that previously worked no longer did.

I discovered that first pip was missing. And to bring pip back you need to explicitly put it in `nativeBuildInputs`. Furthermore to get any CLI executables out like the executables in `csvkit`, you also have to put that into `nativeBuildInputs` or `propagatedNativeBuildInputs`.

Packages that provide executables to be used cannot just be put into `propagatedBuildInputs` as they could be before, they now have to be also in `nativeBuildInputs` as well. If they are python packages, and you want to use their CLI executables and libraries, where are you meant to put them? The manual does not explain this. https://nixos.org/nixpkgs/manual/#building-packages-and-applications

Also why was this change made? Normal stdenv.mkDerivation still ensures that CLI executables are usable when they are inside the `buildInputs`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60243
