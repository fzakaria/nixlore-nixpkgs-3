From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zabbix-agent 3.4
Date: Sat, 05 May 2018 05:31:13 +0000
Message-ID: <39925.c386780963@nixpkgs.nixlore.dev>
In-Reply-To: <39925@nixpkgs.nixlore.dev>
References: <39925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39925#issuecomment-386780963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39925&attempt_id=7f58cce3-d45c-498d-b010-c2f7bdbff0a3)

The following builds were skipped because they don't evaluate on x86_64-darwin: zabbix34

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
