From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: disable library profiling for static executables
Date: Mon, 20 Aug 2018 22:35:04 +0000
Message-ID: <45406.c414485339@nixpkgs.nixlore.dev>
In-Reply-To: <45406@nixpkgs.nixlore.dev>
References: <45406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45406#issuecomment-414485339
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk This makes sense to me, but I don't really know enough to know if it is okay. Does this mean something like `nix-shell -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [mtl pandoc])` in "[9.5.2.5. How to create ad hoc environments for nix-shell](https://nixos.org/nixpkgs/manual/#how-to-create-ad-hoc-environments-for-nix-shell)" already doesn't make the libraries associated with `pandoc` available in the nix shell?
