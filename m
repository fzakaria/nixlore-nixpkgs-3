From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: extend PATH and LD_LIBRARY_PATH
Date: Sat, 25 May 2019 09:59:38 +0000
Message-ID: <62040.r241997596@nixpkgs.nixlore.dev>
In-Reply-To: <62040@nixpkgs.nixlore.dev>
References: <62040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62040#pullrequestreview-241997596
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, this would e.g. also make #61839 possible.

If it should be configurable we could introduce an attribute like `pure ? false` that can be passed to `env.nix` via `buildFHSUserEnv` (@Mic92 would that be enough?).

(Or we could do something like `nix-shell` does and store the original `PATH` to another environment variable like `HOST_PATH`.)

Reviewed-by: primeos <primeos@users.noreply.github.com>
