From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 22 Jul 2018 18:17:37 +0000
Message-ID: <41340.c406886260@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406886260
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To back this off:

```
$ on staging-next
$ nix-shell -A haskellPackages.stack --run "env | grep NIX_LDFLAGS | wc -m"
637

$ on master
$ nix-shell -A haskellPackages.stack --run "env | grep NIX_LDFLAGS | wc -m"
26505
```

Thanks to @dezgeg
