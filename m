From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Tue, 18 Sep 2018 08:59:52 +0000
Message-ID: <46736.c422313944@nixpkgs.nixlore.dev>
In-Reply-To: <46736@nixpkgs.nixlore.dev>
References: <46736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736#issuecomment-422313944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46736&attempt_id=b8fc11b8-4349-4de5-8e64-05aede03463c)

The following builds were skipped because they don't evaluate on x86_64-darwin: mpack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
