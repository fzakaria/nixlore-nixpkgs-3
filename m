From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20180325 -> 20180416
Date: Fri, 20 Apr 2018 08:37:53 +0000
Message-ID: <39204.c383026899@nixpkgs.nixlore.dev>
In-Reply-To: <39204@nixpkgs.nixlore.dev>
References: <39204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39204#issuecomment-383026899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39204&attempt_id=918a17e7-6b6f-45d1-8fa3-3c5edec47086)

The following builds were skipped because they don't evaluate on x86_64-darwin: osinfo-db

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
