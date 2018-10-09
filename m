From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:39:49 +0000
Message-ID: <48124.c428362369@nixpkgs.nixlore.dev>
In-Reply-To: <48124@nixpkgs.nixlore.dev>
References: <48124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48124#issuecomment-428362369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48124&attempt_id=19e0fc5d-87d5-41b8-970b-2a20d29c4267)

The following builds were skipped because they don't evaluate on x86_64-darwin: net_snmp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
