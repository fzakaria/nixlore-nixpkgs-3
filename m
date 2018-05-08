From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.vdom: init at 0.6.0
Date: Tue, 08 May 2018 09:44:41 +0000
Message-ID: <40168.c387346911@nixpkgs.nixlore.dev>
In-Reply-To: <40168@nixpkgs.nixlore.dev>
References: <40168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40168#issuecomment-387346911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40168&attempt_id=78154fb0-a398-4ccd-8844-359df47c46c9)

The following builds were skipped because they don't evaluate on aarch64-linux: idrisPackages.vdom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
