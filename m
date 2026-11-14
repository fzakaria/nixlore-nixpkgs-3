From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-ssh: init at 3.35.0
Date: Sat, 14 Nov 2026 10:59:24 +0000
Message-ID: <587566.c6876260347@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#issuecomment-6876260347
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114105924._NJfTUEsY_IbCBw11U7DdoAxLWIGyn24XPbJtlKoxH8@z>

> @ZeikoFr all four nixpkgs-review platforms are green on `7e108392165c` — could you take another look?

LGTM

There's one thing that could be done but upstream, purple update doesn't detect Nix installs and suggests running with elevated privileges when it can't write to the store (usually happen if you run the non-latest release). Upstream could add a /nix/store check to detect_install_method (src/update.rs), like the existing Homebrew/cargo ones. If you'd like to propose something up there
