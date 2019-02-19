From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] all-packages.nix: move defaults to package files continues^2
Date: Tue, 19 Feb 2019 13:31:41 +0000
Message-ID: <56026.c465128713@nixpkgs.nixlore.dev>
In-Reply-To: <56026@nixpkgs.nixlore.dev>
References: <56026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56026#issuecomment-465128713
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to change the default on Linux here? Given it is Deep Learning, running it CPU-only might be too painful to be useful…

The default doesn't actually change, see the related piece in `all-packages.nix`.

> I wonder how to find out how many users will be hit by such an incompatible rename.

`config.pcmciaUtils` option name does not change, package derivation option name change does not really matter because if somebody has it set via override they'll just get a evaluation error.
