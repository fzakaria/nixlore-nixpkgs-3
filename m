From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 1.15.1147.42-1 -> 1.15.1147.64-1
Date: Mon, 17 Sep 2018 13:36:32 +0000
Message-ID: <46758.c422019065@nixpkgs.nixlore.dev>
In-Reply-To: <46758@nixpkgs.nixlore.dev>
References: <46758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46758#issuecomment-422019065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46758&attempt_id=4e3c43be-b045-439e-b63e-5b622c50d140)

The following builds were skipped because they don't evaluate on x86_64-darwin: vivaldi-ffmpeg-codecs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
