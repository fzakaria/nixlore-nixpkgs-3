From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Thu, 21 Feb 2019 17:04:48 +0000
Message-ID: <50891.c466081186@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-466081186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually regarding the vararg thing, there is a slightly unorthodox way to get that:

```
nix-repl> f = { args = []; __functor = self: arg: self // { args = self.args ++ [ arg ]; }; }

nix-repl> (f 10 20 30).args
[ 10 20 30 ]
```

`__functor` is documented [in the Nix manual](https://nixos.org/nix/manual/#idm140737317926336) so I think it's fine to use it, and this is a very good use case imo.
