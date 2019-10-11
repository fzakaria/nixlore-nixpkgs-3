From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: difference package version between nix-shell and nix-env
Date: Fri, 11 Oct 2019 23:05:57 +0000
Message-ID: <70959.c541251762@nixpkgs.nixlore.dev>
In-Reply-To: <70959@nixpkgs.nixlore.dev>
References: <70959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70959#issuecomment-541251762
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clojurians-org Unfortunately, @veprbl is correct. `nix-shell` and `nix-env` have a different argument structure.
For using the nixpkgs-unstable channel with `nix-shell`, you need to invoke it as `nix-shell -I nixpkgs="<nixpkgs-unstable>" -p cargo --run "cargo --version`
