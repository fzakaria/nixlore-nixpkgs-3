From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 12:49:50 +0000
Message-ID: <54266.c455535508@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455535508
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh another toy example, on how deep this can go:
```
$ nix-build -E '(with import ./. { overlays = [
    (self: super: {
        _merge_python2 = true;
        python2._merge_pkgs = true;
        python2.pkgs.ipython = self.python3.pkgs.ipython;
    })
]; }; [ python2 python2Packages.ipython ])'
/nix/store/l95nkqp7bdimqnz9ixay1aahljzsz7vc-python-2.7.15
/nix/store/0yx0q6v6nisx4fq1vj8x2vc51n7aj5pz-python3.7-ipython-7.1.1
```
