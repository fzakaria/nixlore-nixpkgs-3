From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: withPackages and overrides does not result in correct `passthru`
Date: Fri, 05 Jul 2019 11:45:33 +0000
Message-ID: <64334.c508732478@nixpkgs.nixlore.dev>
In-Reply-To: <64334@nixpkgs.nixlore.dev>
References: <64334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64334#issuecomment-508732478
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See "9.14.2.2.1.2. Overriding Python packages" in the Nixpkgs manual, rewritten as
```
with import <nixpkgs> {};

(let
  python = let
    packageOverrides = self: super: {
      foo = super.numpy.overridePythonAttrs(old: rec {
        name = "foo";
      });
    };
  in pkgs.python3.override {inherit packageOverrides;};

in python.withPackages(ps: [ps.foo])).env
```
The composition does function, however, the `passthru` seems to be incorrect. Just replace `.env` with  `.passthru.pkgs.foo `.
