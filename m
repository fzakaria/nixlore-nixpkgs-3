From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Thu, 20 Sep 2018 15:53:37 +0000
Message-ID: <22669.c423235947@nixpkgs.nixlore.dev>
In-Reply-To: <22669@nixpkgs.nixlore.dev>
References: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669#issuecomment-423235947
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it is technically related but the same happens when trying to install something not for the platform, even if it is under free license.
E.g. under darwin
```
david$ nix-env --version
nix-env (Nix) 2.0.4

david$ nix-env -iA nixpkgs.openscad
# no output

david$ nix-env -v -iA nixpkgs.openscad
evaluating file '/nix/store/c78996sbg76wpps8yqlrdr1al2xmfhkr-nix-2.0.4/share/nix/corepkgs/derivation.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/minver.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/impure.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/booter.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/lists.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/trivial.nix'
evaluating file '/Users/david/.config/nixpkgs/config.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/systems/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/attrsets.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/systems/inspect.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/darwin/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/stage.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/fixed-points.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/adapters.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/build-support/trivial-builders.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/splice.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/all-packages.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/top-level/aliases.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/generic/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/customisation.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/systems/parse.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/types.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/strings.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/options.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/systems/platforms.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/applications/graphics/openscad/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/servers/x11/xorg/default.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/generic/make-derivation.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/pkgs/stdenv/generic/check-meta.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/licenses.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/systems/for-meta.nix'
evaluating file '/nix/store/f8cla5r0x4y03k3xdfjw3f8pzj21as5l-nixpkgs-18.03pre133241.4bb22be3494/nixpkgs/lib/meta.nix'
evaluating file '/nix/store/p6y868r59rmbni063rcbsd8q62ksv03k-env-manifest.nix'
evaluating file '/nix/store/c78996sbg76wpps8yqlrdr1al2xmfhkr-nix-2.0.4/share/nix/corepkgs/buildenv.nix'
evaluating file '/nix/store/c78996sbg76wpps8yqlrdr1al2xmfhkr-nix-2.0.4/share/nix/corepkgs/config.nix'
```
