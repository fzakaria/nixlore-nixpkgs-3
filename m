From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver:services.xserver.xkbOptions is now commas
Date: Sun, 17 Nov 2019 10:51:53 +0000
Message-ID: <73394.c554733923@nixpkgs.nixlore.dev>
In-Reply-To: <73394@nixpkgs.nixlore.dev>
References: <73394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73394#issuecomment-554733923
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a breaking change right? If so, maybe a changelog entry would be good.

No, it shouldn't break any existing module or config:

```
nix-repl> lib.types.str.check "a,b,c"    
true

nix-repl> lib.types.commas.check "a,b,c"
true
```

However if two modules set `xkbOptions` the values will be appended.
