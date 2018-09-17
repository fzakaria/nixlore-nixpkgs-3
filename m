From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvramtool: init at 4.8.1
Date: Mon, 17 Sep 2018 13:18:59 +0000
Message-ID: <46774.c422012377@nixpkgs.nixlore.dev>
In-Reply-To: <46774@nixpkgs.nixlore.dev>
References: <46774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46774#issuecomment-422012377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46774&attempt_id=5c290b64-c09f-4d51-9cb7-fc45908b9a0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: nvramtool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
