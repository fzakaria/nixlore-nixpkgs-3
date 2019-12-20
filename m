From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Fix haskell-lsp and lsp-test references
Date: Fri, 20 Dec 2019 11:31:16 +0000
Message-ID: <76087.c567894588@nixpkgs.nixlore.dev>
In-Reply-To: <76087@nixpkgs.nixlore.dev>
References: <76087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76087#issuecomment-567894588
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it looks like `ghcide` depends on `haskell-lsp ==0.18.*, haskell-lsp-types ==0.18.*`, so updating them here doesn't work.

@mgttlinger Could you make `haskell-lsp_0_18_0_0` and `haskell-lsp_types_0_18_0_0` available?  You can do this by sending a PR adding the required lines to `extra-packages` in `configuration-hackage2nix.yaml` and waiting for hackage-packages.nix to be regenerated.
