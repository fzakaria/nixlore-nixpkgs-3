From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john the ripper segfaults
Date: Thu, 21 Feb 2019 22:23:37 +0000
Message-ID: <55971.c466191678@nixpkgs.nixlore.dev>
In-Reply-To: <55971@nixpkgs.nixlore.dev>
References: <55971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55971#issuecomment-466191678
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding
```
packageOverrides = pkgs: rec {
john = pkgs.john.overrideAttrs (oldAttrs: rec {
            NIX_CFLAGS = [ "-march=native" ];
    });
};
```
to .config/nixpgks/config.nix works.
