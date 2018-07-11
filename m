From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-jmx-httpserver: init at 0.10
Date: Wed, 11 Jul 2018 17:07:29 +0000
Message-ID: <43336.c404243191@nixpkgs.nixlore.dev>
In-Reply-To: <43336@nixpkgs.nixlore.dev>
References: <43336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43336#issuecomment-404243191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43336&attempt_id=c6f59501-32e4-4e7f-8b17-e4227adf304a)

The following builds were skipped because they don't evaluate on aarch64-linux: prometheus-jmx-httpserver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
