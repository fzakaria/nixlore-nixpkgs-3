From: "RobBlackwell" <RobBlackwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Sat, 13 May 2017 11:12:43 +0000
Message-ID: <6206.c301241653@nixpkgs.nixlore.dev>
In-Reply-To: <6206@nixpkgs.nixlore.dev>
References: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206#issuecomment-301241653
X-GitHub-Login: RobBlackwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a general problem with quicklisp loaded libraries looking for shared object dependencies at load time. Here's a workaround that exploits the fact that buildPythonPackage exports vaiables into the resulting nix-shell and can thus set LD_LIBRARY_PATH. I'm new to NixOS so perhaps there is a neater solution?
```
with import <nixpkgs> {};

pkgs.python35Packages.buildPythonPackage {
  name = "test";

  buildInputs = [ pkgs.sbcl ];

  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [
    pkgs.openssl
  ];
}
```
