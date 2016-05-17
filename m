From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepass: no way to install plugins
Date: Tue, 17 May 2016 10:47:59 +0000
Message-ID: <15514.c219683184@nixpkgs.nixlore.dev>
In-Reply-To: <15514@nixpkgs.nixlore.dev>
References: <15514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15514#issuecomment-219683184
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keepass, at least in [master](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/pkgs/applications/misc/keepass/default.nix), already has support for plugins. You'll just need to package them in Nix ([keefox](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/pkgs/applications/misc/keepass-plugins/keefox/default.nix) already has been, as an example) and pass them to the keepass derivation's `plugins` argument.
