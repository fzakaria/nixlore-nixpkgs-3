From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 14:36:21 +0000
Message-ID: <54266.c455566633@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455566633
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH, there is no miracle, and you indeed can't override packages via `pythonPackages`. 
```
    (self: super: {
        pythonPackages.pkgs.pytest = self.python27.pkgs.pytest_39; # doesn't override nixpkgs
        python2.pkgs.pytest = self.python27.pkgs.pytest_37; # same shit
        python27.pkgs.pytest = self.python27.pkgs.pytest_37; # only this works
    })
```
Probably it requires some clever alias resolution, but can be done in separate PR.
