From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch on LiveCD needs CI
Date: Wed, 18 Nov 2015 12:37:37 +0000
Message-ID: <11091.c157698242@nixpkgs.nixlore.dev>
In-Reply-To: <11091@nixpkgs.nixlore.dev>
References: <11091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11091#issuecomment-157698242
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg You're referring to the similarity in:

```
ln: failed to create symbolic link '/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de/nixos/nixpkgs/.': File exists
```

vs @cstrahan issue

```
ln: failed to create symbolic link '/nix/store/zz0hzi5imrg4927v6f8mv281qs6v6pbq-nixos-16.03pre69762.e916273/nixos/nixpkgs/.': File exists
```

The command above definitely worked in 14.04, so there was some regression that's causing nixos-rebuild not to work.

I'm guessing isn't happening for fully installed NixOS right? Otherwise there'd be other people reporting this error. Does anybody even use the LiveCD ISOs?
