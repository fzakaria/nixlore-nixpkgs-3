From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Wed, 13 Mar 2019 22:57:33 +0000
Message-ID: <57123.c472638659@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472638659
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm reading the finalizing commit... I have two questions:
1. Maybe it would be cleaner to support `imports` directive in config? Think of:
```
{
  imports = [ ./my-custom-config-modules.nix ];

  allowBroken = true;  
}
```
Then a) it would be possible to add use-flags thing without amending NixOS code, only `extraScope` needed; b) it would remove the need to pass list of configs, just pass `config = { imports = cfg.config; }`

As for implementation, I think it would require some massaging of config, but should be doable.

2. It also not very cool that `pkgs/top-level/default.nix` includes hacky "check only known options". Yes, I agree this is sole usage, but it may be harder to sell to others. The `unknowns` hack is because module system doesn't support partial checks, right?
