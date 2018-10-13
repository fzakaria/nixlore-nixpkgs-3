From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.21 -> 1.10.23
Date: Sat, 13 Oct 2018 23:13:28 +0000
Message-ID: <48340.c429582876@nixpkgs.nixlore.dev>
In-Reply-To: <48340@nixpkgs.nixlore.dev>
References: <48340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48340#issuecomment-429582876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48340&attempt_id=44655367-f0db-4011-ba06-84b4cc2786da)

The following builds were skipped because they don't evaluate on x86_64-darwin: workrave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
