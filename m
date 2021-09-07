From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib fails to install for python27 due to collision
Date: Tue, 07 Sep 2021 15:52:14 +0000
Message-ID: <36368.c914424935@nixpkgs.nixlore.dev>
In-Reply-To: <36368@nixpkgs.nixlore.dev>
References: <36368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36368#issuecomment-914424935
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

I ended up creating a `shell.nix` with the following contents:
```
with import <nixpkgs> {};

(python2.buildEnv.override {
  extraLibs = with python2Packages; [ matplotlib ];
  ignoreCollisions = true;
}).env
```
and then running `nix-shell` in the same directory as the file.
