From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Sun, 03 Feb 2019 22:29:29 +0000
Message-ID: <53407.c460095055@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-460095055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we do not need 32 bit libraries on `system = "x86_64-linux"`, therefore there is not need for multilib. If we want to run 32 bit app, we can use the variant for `system = "i686-linux"` through `pkgsi686Linux`, see [red](https://github.com/NixOS/nixpkgs/blob/ed5ec8b375e6a2b254c6110ff5124b3a95e019d7/pkgs/development/interpreters/red/default.nix) for an example.
