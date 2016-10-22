From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sat, 22 Oct 2016 15:34:45 +0000
Message-ID: <19361.c255535192@nixpkgs.nixlore.dev>
In-Reply-To: <19361@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-255535192
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

> the alternative would be sed regexp.

What do you think about

``` bash
HOOKS=$(find ${cfg.repositoryRoot} -mindepth 4 -maxdepth 4 -type f -wholename "*git/hooks/*")
sed -i 's,"/nix/store/[a-z0-9.-]+/bin/gogs,${pkgs.gogs.bin}/bin/gogs,g' $HOOKS
sed -i 's,"/nix/store/[a-z0-9.-]+/bin/env,${pkgs.coreutils.bin}/bin/env,g' $HOOKS
sed -i 's,"/nix/store/[a-z0-9.-]+/bin/perl,${pkgs.perl.bin}/bin/perl,g' $HOOKS
sed -i 's,"/nix/store/[a-z0-9.-]+/bin/bash,${pkgs.bash.bin}/bin/bash,g' $HOOKS
```

?
