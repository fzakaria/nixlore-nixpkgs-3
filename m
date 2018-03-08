From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question(newbie): how do I set an environment variable in nix-shell for rust packages?
Date: Thu, 08 Mar 2018 21:41:10 +0000
Message-ID: <36542.c371633892@nixpkgs.nixlore.dev>
In-Reply-To: <36542@nixpkgs.nixlore.dev>
References: <36542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36542#issuecomment-371633892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this:
```nix
with import <nixpkgs> {};
((import ./novault.nix).novault {}).override {
  crateOverrides = defaultCrateOverrides // {
    novault = attrs: {
      buildInputs = [ xorg.libX11 xorg.libXtst ];

      LIBRARY_PATH = "${xorg.libX11}/lib:${xorg.libXtst}/lib";
      PKG_CONFIG_PATH = "${openssl}/lib/pkgconfig";
    };
  };
}
```
