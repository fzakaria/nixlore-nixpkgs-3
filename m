From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Wed, 28 Aug 2019 07:38:56 +0000
Message-ID: <47415.c525623098@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-525623098
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@masaeedu Since cabal AFAIK hasn't got an explicit nix integration, you would have to add the nix dependencies yourself. They are needed for static or dynamic linking. So without stack, @srhb's approach with this command is the closest: `cabal2nix . --shell > shell.nix && $(nix-build shell.nix)/bin/tempgloss`
