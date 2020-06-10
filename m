From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualbox-guest: support VMSVGA graphics adapter
Date: Wed, 10 Jun 2020 23:46:18 +0000
Message-ID: <86473.c642323585@nixpkgs.nixlore.dev>
In-Reply-To: <86473@nixpkgs.nixlore.dev>
References: <86473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86473#issuecomment-642323585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed looks like it is needed. Without it, the appliance built with `nix-build nixos/release.nix -A ova.x86_64-linux` is imported with VBoxVGA as graphics controller; with it it uses VMSVGA correctly so we need that to match the documentation.
