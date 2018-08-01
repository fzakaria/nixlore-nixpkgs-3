From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmtool: init at 0.2.4
Date: Wed, 01 Aug 2018 09:38:30 +0000
Message-ID: <43975.c409515769@nixpkgs.nixlore.dev>
In-Reply-To: <43975@nixpkgs.nixlore.dev>
References: <43975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43975#issuecomment-409515769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43975&attempt_id=1ed16a13-97c7-4ce4-b766-df50f8bd07bf)

The following builds were skipped because they don't evaluate on x86_64-darwin: ldmtool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
