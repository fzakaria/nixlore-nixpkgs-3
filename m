From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: attrs -> attrsOf for system.build
Date: Sun, 16 Feb 2020 10:22:18 +0000
Message-ID: <80162.c586689602@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162#issuecomment-586689602
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil so `attrsOf unspecified` doesn't work. It turns out, whenever `config.system.build.manual.manualHTMLIndex` is called, module system doesn't know that `system.build.manual.manualHTMLIndex` is really `system.build` subattr option.

Maybe it's possible to fix modules.nix somehow, but for now `lazyAttrsOf unspecified` is a real workaround.

much thanks @GrahamcOfBorg for catching this.
