From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea.*: should not hardcode oraclejdk8
Date: Fri, 22 Jan 2016 18:39:01 +0000
Message-ID: <12555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12555
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the IntelliJ derivation hardcodes oraclejdk8, and AFAICT the only way to override this choice is by overriding oraclejdk8 itself:

``` nix
{ nixpkgs.config.packageOverrides = pkgs: { oraclejdk8 = pkgs.openjdk8; }; }
```

(I have tried `idea.idea-community.override { jdk = openjdk8; }` and `idea.idea-community.overrideDerivation (oldAttrs: { jdk = openjdk8; })` with no effect.)

Can we make this overridable somehow?
(FWIW, I've had no problems with 15 and 15 EAP under openjdk8, although I'm getting redraw artifacts with 16 EAP.)

cc @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12555
