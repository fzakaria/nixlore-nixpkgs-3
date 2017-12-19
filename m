From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Tue, 19 Dec 2017 08:17:21 +0000
Message-ID: <32821.c352671041@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-352671041
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has come up before. Personally, I don't *want* system libraries to be found automatically. I want the necessary search paths to be configured with Cabal so that these paths are recorded in the generated package config files. This is necessary for packages compiled inside of a `nix-shell` environment to work outside of that environment, too.
