From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-polkit-agent: init at 0.2.1; dpa-ext-gnomekeyring: init at 0.1.0
Date: Tue, 16 Oct 2018 16:56:53 +0000
Message-ID: <48576.c430314562@nixpkgs.nixlore.dev>
In-Reply-To: <48576@nixpkgs.nixlore.dev>
References: <48576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48576#issuecomment-430314562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48576&attempt_id=75e12df3-27dc-436a-aac6-0ca83448f1b5)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-polkit-agent, deepin.dpa-ext-gnomekeyring

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
