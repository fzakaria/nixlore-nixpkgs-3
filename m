From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: default to withGnome
Date: Fri, 13 Dec 2019 22:33:50 +0000
Message-ID: <75583.c565634278@nixpkgs.nixlore.dev>
In-Reply-To: <75583@nixpkgs.nixlore.dev>
References: <75583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75583#issuecomment-565634278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use of aliases:

```ShellSession
$ rg gnome3.+networkmanagerapplet
pkgs/desktops/pantheon/default.nix
159:    inherit (gnome3) networkmanagerapplet;
197:    inherit (gnome3) networkmanagerapplet;

pkgs/tools/networking/network-manager/strongswan.nix
13:  buildInputs = [ networkmanager strongswanNM libsecret gtk3 gnome3.networkmanagerapplet ];

pkgs/tools/networking/network-manager/vpnc/default.nix
27:    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret gnome3.networkmanagerapplet ];

pkgs/tools/networking/network-manager/fortisslvpn/default.nix
28:    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret gnome3.networkmanagerapplet ];

pkgs/tools/networking/network-manager/iodine/default.nix
28:    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret gnome3.networkmanagerapplet ];

pkgs/tools/networking/network-manager/openvpn/default.nix
28:    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret gnome3.networkmanagerapplet ];
```
