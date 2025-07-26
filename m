From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/system/dbus: switching the implementation from "broker" to "dbus" causes `nixos-rebuild switch` to stall
Date: Sat, 26 Jul 2025 11:53:42 +0000
Message-ID: <428577.c3121686850@nixpkgs.nixlore.dev>
In-Reply-To: <428577@nixpkgs.nixlore.dev>
References: <428577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428577#issuecomment-3121686850
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone's asking themselves

> But why would you downgrade from dbus broker?

I found this bug by disabling `programs.uwsm` after I had no need for it anymore. This module [enables dbus broker implicitly](https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/nixos/modules/programs/wayland/uwsm.nix#L112), so disabling it also reverts the dbus implementation back to default.
