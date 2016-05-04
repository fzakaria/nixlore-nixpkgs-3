From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a guard to prevent `NIXPKGS_CONFIG` from leaking into `nixos-rebuild`/hydra farm builds
Date: Wed, 04 May 2016 20:57:51 +0000
Message-ID: <15230.c217000586@nixpkgs.nixlore.dev>
In-Reply-To: <15230@nixpkgs.nixlore.dev>
References: <15230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15230#issuecomment-217000586
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking inspiration from f28b71023cba59ba819b0978ebffa70e3e4d1785, maybe the build farm could run with `NIXPKGS_CONFIG=/path/to/broken.nix` where the contents of broken.nix are: `NIXPKGS_CONFIG_IS_LEAKING_INTO_YOUR_DERIVATION)`

(The closing parens `)` is there to make absolutely sure a parse error is triggered)
