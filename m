From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Tue, 16 Jun 2020 13:27:47 +0000
Message-ID: <56348.c644765086@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-644765086
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for those who want an overlay, here you go:

```nix
(self: super: {
  go = super.go.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ [ self.makeWrapper ];
    postInstall = with self.darwin.apple_sdk.frameworks; ''
      wrapProgram $out/share/go/bin/go \
        --suffix CGO_CFLAGS  ' ' '-iframework ${CoreFoundation}/Library/Frameworks -iframework ${Security}/Library/Frameworks' \
        --suffix CGO_LDFLAGS ' ' '-F${CoreFoundation}/Library/Frameworks -F${Security}/Library/Frameworks'
    '';
  });
})
```
