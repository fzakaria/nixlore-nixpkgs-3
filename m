From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 23:54:59 +0000
Message-ID: <66346.c520098140@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520098140
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, I have this in my head that `types.path` is worse than `types.str` for sensitive files because it could accidentally put files in the world-readable /nix/store. But I can't actually reproduce this, `types.str` always seems to behave the same as `types.path` no matter what I do:

```nix
nix-repl> types.str.merge [] [ { value = ./default.nix; } ]
/home/infinisil/src/nixpkgs/default.nix

nix-repl> types.path.merge [] [ { value = ./default.nix; } ]
/home/infinisil/src/nixpkgs/default.nix

nix-repl> "${types.str.merge [] [ { value = ./default.nix; } ]}"
"/nix/store/9zpky4yjghjn02aprqfnz7ymfwvy156g-default.nix"

nix-repl> "${types.path.merge [] [ { value = ./default.nix; } ]}"
"/nix/store/9zpky4yjghjn02aprqfnz7ymfwvy156g-default.nix"

nix-repl> builtins.typeOf (types.str.merge [] [ { value = ./default.nix; } ])
"path"

nix-repl> builtins.typeOf (types.path.merge [] [ { value = ./default.nix; } ])
"path"
```

I feel a bit stupid now for having recommended `types.path` for sensitive things all this time. If I'm missing something I'd love to know
