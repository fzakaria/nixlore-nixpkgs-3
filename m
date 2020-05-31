From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tsun doesn't start up
Date: Sun, 31 May 2020 12:43:49 +0000
Message-ID: <88046.c636466450@nixpkgs.nixlore.dev>
In-Reply-To: <88046@nixpkgs.nixlore.dev>
References: <88046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-636466450
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the `NODE_PATH` that needs to be set, so this would work:
```
    tsun = super.tsun.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ pkgs.makeWrapper ];
      postInstall = ''
        wrapProgram "$out/bin/tsun" \
        --prefix NODE_PATH : ${super.typescript}/lib/node_modules
      '';
    });
```

I see now that there are other overrides in the `default.nix` so I should update this package with this code there.
