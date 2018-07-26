From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: 20170527 -> 1.3.2
Date: Thu, 26 Jul 2018 09:29:11 +0000
Message-ID: <44114.c408036862@nixpkgs.nixlore.dev>
In-Reply-To: <44114@nixpkgs.nixlore.dev>
References: <44114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44114#issuecomment-408036862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44114&attempt_id=549a7f0f-f5d6-4f69-b6d7-99ed62c13e30)

The following builds were skipped because they don't evaluate on x86_64-darwin: cfssl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
