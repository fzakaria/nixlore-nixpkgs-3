From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseeffects: init at 4.1.3
Date: Mon, 09 Jul 2018 00:06:51 +0000
Message-ID: <43236.c403327929@nixpkgs.nixlore.dev>
In-Reply-To: <43236@nixpkgs.nixlore.dev>
References: <43236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43236#issuecomment-403327929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43236&attempt_id=cdc685fe-e524-45f1-b4ff-0a1adea684ec)

The following builds were skipped because they don't evaluate on x86_64-darwin: gst_all_1.gst-plugins-bad, pulseeffects

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
