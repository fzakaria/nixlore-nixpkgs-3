From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Wed, 31 Oct 2018 17:25:26 +0000
Message-ID: <49080.c434776044@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-434776044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=df0fcd7b-7ccc-4153-9a81-5b0ddabd7807)

The following builds were skipped because they don't evaluate on x86_64-darwin: hybridreverb2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
