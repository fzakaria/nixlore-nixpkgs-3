From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Wed, 16 Aug 2017 22:25:08 +0000
Message-ID: <15461.c322916562@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-322916562
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Number 2 was probably due to `crossAttrs.configureFlags` wiping out the hack, not the extra `nativeBuildInputs`. Those are now added anyways, since at least https://github.com/NixOS/nixpkgs/pull/27365 and controlled by `configurePlatforms` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L28-L30.

That means all 4 are solved and this can be closed!
