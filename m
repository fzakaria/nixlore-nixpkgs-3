From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level nixpkgs-headless package set
Date: Mon, 11 Sep 2017 09:55:09 +0000
Message-ID: <29135.c328480893@nixpkgs.nixlore.dev>
In-Reply-To: <29135@nixpkgs.nixlore.dev>
References: <29135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-328480893
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for this. FYI, the `noXlibs` option does not actually prevent xlibs from being installed when `networking.networkmanager.enable = true;` is set, since the module [references](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/networkmanager.nix#L256) `networkmanager_strongswan`, which doesn't support any 'headless' build. I'm not sure if this is broken behaviour since noXlibs documentation doesn't specifically mention networkmanager, but it seems to be the intention of the module.
