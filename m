From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: 2017-10-30 -> 2018-08-26
Date: Tue, 04 Sep 2018 12:26:51 +0000
Message-ID: <46039.c418348123@nixpkgs.nixlore.dev>
In-Reply-To: <46039@nixpkgs.nixlore.dev>
References: <46039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46039#issuecomment-418348123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46039&attempt_id=74489d9a-292f-4ea3-bc76-a073e9cc3aa2)

The following builds were skipped because they don't evaluate on x86_64-darwin: arx-libertatis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
