From: "ppickfor" <ppickfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildImage: fix add / to end of source cp to resolve any softlinks
Date: Fri, 16 Sep 2016 23:46:20 +0000
Message-ID: <18426.c247733380@nixpkgs.nixlore.dev>
In-Reply-To: <18426@nixpkgs.nixlore.dev>
References: <18426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18426#issuecomment-247733380
X-GitHub-Login: ppickfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like symlinkJoin is a better way of doing this

adding / does cause errors if you use symlinkJoin

https://gist.github.com/ppickfor/9d170b7cf7581082fa3ed2eea11ed032
gives

```
Adding contents
cp: will not create hard link 'layer/sbin' to directory 'layer/bin'
[   18.079306] reboot: Power down
builder for ‘/nix/store/qwgfk85nlp77hlwygbfdrj62f1c9al08-docker-layer.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/lihx06n14bd2yaxkkcalsyvl25pzvgkk-nix-rustdt.tar.gz.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/lihx06n14bd2yaxkkcalsyvl25pzvgkk-nix-rustdt.tar.gz.drv’ failed
```

Should the manual be updated to add symlinkJoin?

https://nixos.org/nixpkgs/manual/#ssec-pkgs-dockerTools-buildImage
