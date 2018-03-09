From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question(newbie): how do I set an environment variable in nix-shell for rust packages?
Date: Fri, 09 Mar 2018 00:35:25 +0000
Message-ID: <36542.c371673517@nixpkgs.nixlore.dev>
In-Reply-To: <36542@nixpkgs.nixlore.dev>
References: <36542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36542#issuecomment-371673517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
with import <nixpkgs> {};
((import ./novault.nix).novault {}).override {
  crateOverrides = defaultCrateOverrides // {
    novault = attrs: { buildInputs = [
      rustc cargo openssl pkgconfig # for nix-shell
      xorg.libX11 xorg.libXtst
    ]; };
  };
}
```
works for me in `nix-shell --pure`, no need to set the env vars manually.
