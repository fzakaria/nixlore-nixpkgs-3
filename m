From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.11.0 -> 0.13.0
Date: Fri, 14 Sep 2018 22:58:30 +0000
Message-ID: <46677.c421505268@nixpkgs.nixlore.dev>
In-Reply-To: <46677@nixpkgs.nixlore.dev>
References: <46677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46677#issuecomment-421505268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46677&attempt_id=29fc9524-47e1-433b-9239-aafd7a30c7c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: prometheus-snmp-exporter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
