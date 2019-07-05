From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: withPackages and overrides does not result in correct `passthru`
Date: Fri, 05 Jul 2019 11:51:16 +0000
Message-ID: <64334.c508733838@nixpkgs.nixlore.dev>
In-Reply-To: <64334@nixpkgs.nixlore.dev>
References: <64334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64334#issuecomment-508733838
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following solves the issue:
```
with import <nixpkgs> {};

(let
  python = let
    packageOverrides = self: super: {
      foo = super.numpy.overridePythonAttrs(old: rec {
        name = "foo";
      });
    };
  in pkgs.python3.override {inherit packageOverrides; self = python;};

in python.withPackages(ps: [ps.foo])).passthru.pkgs.foo
```
Note the `self = python`.
