From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Wed, 31 Oct 2018 16:31:37 +0000
Message-ID: <49526.c434756222@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-434756222
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed wrapping mkDerivation in callPackage solves the problem. But my real problem was when cross compiling talloc, which uses callPackage. It seems giving arguments to callPackage breaks the spliciing:
```nix
with import <nixpkgs> {
      crossSystem = { config = "aarch64-unknown-linux-gnu"; };
};
callPackage ({ stdenv, fetchurl, python, pkgconfig, readline, libxslt
, docbook_xsl, docbook_xml_dtd_42}:
stdenv.mkDerivation {
      name = "foo";
      nativeBuildInputs = [python];
      strictDeps = true;
      buildCommand = ''
            echo PATH=$PATH
            echo nbi=$nativeBuildInputs
            python --version
            touch $out
      '';
}) { python = python2; }

```
This also puts the wrong python2 in the PATH.
If I remove `python = python2` it builds.
If this is "expected", please close the issue, but I think this behavior is unwanted.
