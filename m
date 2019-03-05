From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make it possible to disable the python setup-hook
Date: Tue, 05 Mar 2019 20:34:07 +0000
Message-ID: <56907.c469846658@nixpkgs.nixlore.dev>
In-Reply-To: <56907@nixpkgs.nixlore.dev>
References: <56907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56907#issuecomment-469846658
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a simple example. Having mkPythonPackage bring packages into scope automatically is fine, but there are cases where a build wants more than one interpreter available without pulling in propagated packages through PYTHONPATH.

```nix
{ stdenv, python3, awscli }:

stdenv.mkDerivation {
  name = "example";
  buildInputs = [ python3 awscli ];
  buildCommand = ''
    python3 -c 'import sys'
    touch $out
  '';
}
```
