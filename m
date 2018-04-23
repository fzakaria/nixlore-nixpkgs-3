From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-engine: 20170914 -> 20180129
Date: Mon, 23 Apr 2018 20:59:48 +0000
Message-ID: <36565.c383721070@nixpkgs.nixlore.dev>
In-Reply-To: <36565@nixpkgs.nixlore.dev>
References: <36565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36565#issuecomment-383721070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36565&attempt_id=2ab40fbb-adae-4889-97c1-aad7daefeb97)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-compute-engine

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
