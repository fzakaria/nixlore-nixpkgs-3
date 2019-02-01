From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LanguageCLient-neovim: virttext support
Date: Fri, 01 Feb 2019 04:50:04 +0000
Message-ID: <54948.c459605328@nixpkgs.nixlore.dev>
In-Reply-To: <54948@nixpkgs.nixlore.dev>
References: <54948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54948#issuecomment-459605328
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can solve your error by changing the [`cargoSha256` attribute](https://github.com/NixOS/nixpkgs/blob/894292f4f1c81820dd4d8fe00155d8f72501badf/pkgs/misc/vim-plugins/overrides.nix#L50) to for example `0000000000000000000000000000000000000000000000000000`, it should then fail to build with an error showing you the correct `cargoSha256` like any other fixed-output derivation (e.g. a package source). Correcting that should solve the dependency not found error, at least it did when I had a similar error in my Rust project. From what I understand the `cargoSha256` attribute locks down the Rust dependencies, so it won't find any other dependencies, but I find the error message a bit misleading.
