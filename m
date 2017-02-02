From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Thu, 02 Feb 2017 10:27:30 +0000
Message-ID: <22311.c276920844@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276920844
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end, this is *the* downside of symlinking. In the past, `python.buildEnv` would only symlink Python packages (that is, packages that had `pythonPath` set) however I changed that in https://github.com/NixOS/nixpkgs/pull/18696. See https://github.com/NixOS/nixpkgs/pull/18273 for the motivation.

> @FRidh but when the error happens, isnt is possible/sensible to backtrac the dependencies?

Exactly what would you want to see? At the left you see the store path of the actual package, and on the right of the `env`. If you want to find out how it appeared in the store path of the env you can use `nix-store -q --tree <hash of env>`.
