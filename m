From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policy on checks/logic in stdenv.mkDerivation
Date: Wed, 27 Sep 2017 13:23:06 +0000
Message-ID: <29847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29847
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-243241309 and https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298310989, logic in `mkDerivation` seems discouraged on the basis of increased evaluation time. However, since 17.09 we seem to have grown at least these new ones:

https://github.com/NixOS/nixpkgs/blob/51179c6e888b03ae3b42f67e2bc85ca0112d7677/pkgs/stdenv/generic/make-derivation.nix#L50-L57

and

https://github.com/NixOS/nixpkgs/blob/51179c6e888b03ae3b42f67e2bc85ca0112d7677/pkgs/stdenv/generic/make-derivation.nix#L114-L121

I don't know if "bloat" in `mkDerivation` is still considered a problem or not, but if it is this probably deserves documenting somewhere and making sure that the policy is applied consistently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29847
