From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.15.1 -> 3.16.1
Date: Sat, 23 Jun 2018 17:38:56 +0000
Message-ID: <42443.c399696037@nixpkgs.nixlore.dev>
In-Reply-To: <42443@nixpkgs.nixlore.dev>
References: <42443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42443#issuecomment-399696037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42443&attempt_id=f97ae7f7-dcbc-4811-8a83-c76231b6def7)

The following builds were skipped because they don't evaluate on x86_64-darwin: syslogng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
