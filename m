From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env and nixpkgs/config.nix matches no derivations
Date: Thu, 04 May 2017 01:04:49 +0000
Message-ID: <25474.c299076148@nixpkgs.nixlore.dev>
In-Reply-To: <25474@nixpkgs.nixlore.dev>
References: <25474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25474#issuecomment-299076148
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want `packageOverrides`; see http://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides. I consider it bad that we don't check the schema of config.nix, but you could set `all = throw "haha";` and it would never fail because nothing refers to it.
