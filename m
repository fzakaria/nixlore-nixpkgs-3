From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conglomerate: init at 2017-09-10
Date: Tue, 01 May 2018 15:31:01 +0000
Message-ID: <39630.c385700544@nixpkgs.nixlore.dev>
In-Reply-To: <39630@nixpkgs.nixlore.dev>
References: <39630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39630#issuecomment-385700544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39630&attempt_id=e3411df2-c2ba-4c3e-8fe1-4f3eefe5b3c6)

The following builds were skipped because they don't evaluate on x86_64-darwin: conglomerate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
