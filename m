From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 01:11:08 +0000
Message-ID: <56227.c470342089@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-470342089
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a test for "headless" use flag
```
    container = { config, ... }: {
      boot.isContainer = true;
      services.openssh.enable = true;
    };

    smallHeadlessContainer1 = makeClosure ({ config, ... }: {
        imports = [ container ];

        nixpkgs.overlays = singleton (const (super: {
          dbus = super.dbus.override { x11Support = false; };
          networkmanager-fortisslvpn = super.networkmanager-fortisslvpn.override { withGnome = false; };
          networkmanager-l2tp = super.networkmanager-l2tp.override { withGnome = false; };
          networkmanager-openconnect = super.networkmanager-openconnect.override { withGnome = false; };
          networkmanager-openvpn = super.networkmanager-openvpn.override { withGnome = false; };
          networkmanager-vpnc = super.networkmanager-vpnc.override { withGnome = false; };
          networkmanager-iodine = super.networkmanager-iodine.override { withGnome = false; };
          pinentry = super.pinentry.override { gtk2 = null; qt = null; };
          gobject-introspection = super.gobject-introspection.override { x11Support = false; };
        }));
    });

    smallHeadlessContainer2 = makeClosure ({ config, ... }: {
        imports = [ container ];

        nixpkgs.config.use.headless = true;
    });
```
First container has https://github.com/NixOS/nixpkgs/blob/5dee926eb9f53b3e6990a528da30006fe2a6b931/nixos/modules/config/no-x-libs.nix#L29-L39 copied verbatim, so I'm emulating `enivornment.noXlibs`. Second one uses USE flag.
```
$ nix-build ./nixos/release.nix -A closures.smallHeadlessContainer1.x86_64-linux
/nix/store/mq351zhncy6ajmf8wn3x6pmix0zrscz7-nixos-system-nixos-19.03pre130979.gfedcba

$ nix-build ./nixos/release.nix -A closures.smallHeadlessContainer2.x86_64-linux
/nix/store/mq351zhncy6ajmf8wn3x6pmix0zrscz7-nixos-system-nixos-19.03pre130979.gfedcba
```
So both approaches are equal (yes, I know, only dbus and pinentry were rebuilt here).

The use of module system is questionable. If there will never be module merges, then typechecking can be optimized. In my test this PR added 3Mb overhead
