From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix by using python-enabled boost
Date: Wed, 11 Jul 2018 08:50:44 +0000
Message-ID: <43312.c404094226@nixpkgs.nixlore.dev>
In-Reply-To: <43312@nixpkgs.nixlore.dev>
References: <43312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43312#issuecomment-404094226
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find this strange that this is needed. See 
```nix
  # Build boost for this specific Python version
  # TODO: use separate output for libboost_python.so
  boost = toPythonModule (pkgs.boost.override {
    inherit (self) python numpy;
    enablePython = true;
  });
```
in `python-packages.nix`. I would expect that `boost` to be used, or is the `with` not shadowing the `boost` as I expected.
