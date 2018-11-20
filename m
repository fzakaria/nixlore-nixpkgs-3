From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Tue, 20 Nov 2018 16:35:49 +0000
Message-ID: <50828.c440339207@nixpkgs.nixlore.dev>
In-Reply-To: <50828@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#issuecomment-440339207
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cabal2nix PR should take care of `appendConfigureFlag "-fopengl"` and `addExtraLibrary super.OpenGLRaw` (which I'm hoping now ends up implied by the flag.

What about `addPkgconfigDepend pkgs.libGLU_combined` and `addSetupDepend pkgs.fltk14`, do those go somewhere in cabal2nix as well?
