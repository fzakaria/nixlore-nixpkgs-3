From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 14:10:13 +0000
Message-ID: <54266.c455558089@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455558089
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I found a problem with deep overriding python packages, but this was because python packages don't use `self` to apply any package overrides. Added a quick fix, now this builds `vine` package with `pytest` overriden in `vine`-s buildInputs:
```
nix-build -E '(with import ./. { overlays = [
    (self: super: {
        _merge_python27 = true;
        python27._merge_pkgs = true;
        #python27.pkgs.pytest = self.python27.pkgs.pytest_39; # default
        python27.pkgs.pytest = self.python27.pkgs.pytest_37;
    })
]; }; [ python27.pkgs.vine ])'
```
