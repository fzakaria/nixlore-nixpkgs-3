From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webpack CLI requires webpack-cli
Date: Sun, 28 Nov 2021 23:03:24 +0000
Message-ID: <42275.c981169447@nixpkgs.nixlore.dev>
In-Reply-To: <42275@nixpkgs.nixlore.dev>
References: <42275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42275#issuecomment-981169447
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I basically tried to edit `pkgs/development/node-packages/default.nix` and add
```nix
webpack-cli = super.webpack-cli.override {
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postInstall = ''
    wrapProgram "$out/bin/webpack-cli" \
      --prefix NODE_PATH : ${self.webpack}/lib/node_modules
  '';
};
```
but it didn't work.
