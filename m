From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Mon, 26 Sep 2016 15:59:02 +0000
Message-ID: <17428.c249613542@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-249613542
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simplified the changes somewhat. It doesn't work entirely yet, but I think it is an improvement nevertheless.

The following example shows how to build scipy with an older version of numpy
```
python35.override{ pkgOverrides =  self: super: {numpy = self.numpy_1_10;} ;}).pkgs.scipy
```
and this derivation can be build with
```
$ nix-build -E 'with import <nixpkgs>{}; (pkgs.python35.override{ pkgOverrides =  self: super: {numpy = self.numpy_1_10;} ;}).pkgs.scipy
```
Furthermore, `python.buildEnv` is currently broken, no idea why.

@layus , lti doesn't work yet work. I guess I have to find the right spot to apply makeOverridable.
