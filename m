From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong documentation for non-free packages
Date: Wed, 16 Oct 2019 23:33:19 +0000
Message-ID: <67830.c542933425@nixpkgs.nixlore.dev>
In-Reply-To: <67830@nixpkgs.nixlore.dev>
References: <67830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67830#issuecomment-542933425
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you want to whitelist a mix of unfree packages by name, some of which use `pname` while the others still use `name` (e.g. currently steam and its dependencies), the following will work:
```nix
{
  # ...

  nixpkgs.config.allowUnfreePredicate = (pkg:
    builtins.elem (pkg.pname or (builtins.parseDrvName pkg.name).name) [
      "steam"
      "steam-original"
      "steam-runtime"
    ]
  );

  # ...
}
```

Due to [operator precedence](https://nixos.wiki/wiki/Nix_Expression_Language#Operators), the parentheses can be dropped, but I find the resulting code harder to understand:
```nix
{
  # ...

  nixpkgs.config.allowUnfreePredicate = (pkg:
    builtins.elem pkg.pname or (builtins.parseDrvName pkg.name).name [
      "steam"
      "steam-original"
      "steam-runtime"
    ]
  );

  # ...
}
```
