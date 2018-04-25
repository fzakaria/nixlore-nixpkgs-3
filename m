From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.358 -> 1.9.0.375
Date: Wed, 25 Apr 2018 21:30:27 +0000
Message-ID: <39490.c384440627@nixpkgs.nixlore.dev>
In-Reply-To: <39490@nixpkgs.nixlore.dev>
References: <39490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39490#issuecomment-384440627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39490&attempt_id=8408ce49-3c7b-4359-aa8a-5b0edd07dc23)

The following builds were skipped because they don't evaluate on aarch64-linux: clojure

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
