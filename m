From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Tue, 28 Jun 2016 09:52:47 +0000
Message-ID: <16570.c229004232@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-229004232
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do this with .git:

```
~/Documents/nixpkgs $ git checkout 453086a  
~/Documents/nixpkgs $ sudo nixos-rebuild dry-build -I nixpkgs=$HOME/Documents/nixpkgs
building the system configuration...
these derivations will be built:
  /nix/store/75aq7svzrrwv2y0by0xw9dmkzlz41jvv-manual-olinkdb.drv
```

Maybe it is something in your config?
