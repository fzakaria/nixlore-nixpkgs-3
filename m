From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Fri, 29 Apr 2016 02:41:48 +0000
Message-ID: <15043.c215614404@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-215614404
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 `pkgs/default.nix` composes the whole thing, while `pkgs/top-level/default.nix` composes just one stage --- its not just a matter of default arguments.

How about (_edit_ wrote wrong things):
- `pkgs/top-level/default.nix`  -> `pkgs/top-level/stage.nix`
- `pkgs/default.nix`  -> `pkgs/top-level/default.nix`

which, like yours, keeps the "entry point" in the same location.

I do like the idea of just sticking the impure stuff in `/defaut.nix` :)
