From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Sat, 10 Aug 2019 05:59:44 +0000
Message-ID: <66346.c520121263@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520121263
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil the second to last is strange, because
```
nix-repl> builtins.typeOf "${/etc/nixos/configuration.nix}"
"string"
```

And yes, `types.path` is bad choice for password files. It was first reported in https://discourse.nixos.org/t/re-use-existing-home-migrating-from-ubuntu/2353
