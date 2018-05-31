From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: include Kafka Connect shell scripts
Date: Thu, 31 May 2018 19:47:06 +0000
Message-ID: <41322.c393656730@nixpkgs.nixlore.dev>
In-Reply-To: <41322@nixpkgs.nixlore.dev>
References: <41322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41322#issuecomment-393656730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41322&attempt_id=3ba3e04c-74cc-4f0d-8140-ae70b7ace1a0)

The following builds were skipped because they don't evaluate on aarch64-linux: apacheKafka_1_1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
