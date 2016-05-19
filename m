From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Thu, 19 May 2016 19:45:04 +0000
Message-ID: <15469.c220431634@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-220431634
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `builtins.fetchgit` (in current Nix master branch) fetches from git without checking hash. Useful for CI/Hydra and such. `pkgs.fetchgit` requires a hash, but it would be **really** useful if those those functions would yield the same hash for same git revision
