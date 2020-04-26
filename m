From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sun, 26 Apr 2020 00:36:59 +0000
Message-ID: <82422.c619460163@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-619460163
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piotr-szegda  Try adding this to your nixos config:

```
  nixpkgs.overlays = [
    (self: super: {
      flatpak = super.flatpak.override {
        p11-kit = self.p11-kit.overrideAttrs (attrs: {
          configureFlags = [
            "--sysconfdir=/etc"
            "--localstatedir=/var"
            "--with-trust-paths=/etc/ssl/certs/ca-certificates.crt"
          ];
        });
      };
    })
  ];
```
