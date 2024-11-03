From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webpack CLI requires webpack-cli
Date: Sun, 03 Nov 2024 17:26:51 +0000
Message-ID: <42275.c2453503792@nixpkgs.nixlore.dev>
In-Reply-To: <42275@nixpkgs.nixlore.dev>
References: <42275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42275#issuecomment-2453503792
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me

```nix
webpack-cli = pkgs.nodePackages.webpack-cli.override {
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postInstall = ''
    wrapProgram "$out/bin/webpack-cli" \
      --set WEBPACK_PACKAGE ${pkgs.nodePackages.webpack}/lib/node_modules/webpack
  '';
};
```
