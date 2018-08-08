From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 01:10:48 +0000
Message-ID: <44650.c411251474@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411251474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=78db4123-de4d-4836-823c-acdeb6855495)

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
