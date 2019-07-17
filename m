From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Wed, 17 Jul 2019 18:49:45 +0000
Message-ID: <62955.c512521654@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-512521654
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, I hadn't realized until I tried this in conjunction with my no-networking patches that setting `networking.resolvconf.enable = false` directly fails with this error:

```
error: The option `networking.resolvconf.enable' has conflicting definitions, in `.../configuration.nix' and `.../nixpkgs/nixos/modules/config/resolvconf.nix'.
```

Should there be a `mkDefault` in the definition in `resolvconf.nix`? I know the option is marked as `internal`, so is the intent that the only way to disable it is to set `environment.etc."resolv.conf".enable = false` or similar?
