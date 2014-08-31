From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Sun, 31 Aug 2014 21:38:35 +0000
Message-ID: <3491.c54002174@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-54002174
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `nix-bundle` no-ops the gem download and install steps and instead saves their metadata in the expression. Then I use importGems in default.nix, which means that they're in scope for nix-shell.
