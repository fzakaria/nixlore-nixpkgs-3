From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Fri, 20 Oct 2017 08:39:43 +0000
Message-ID: <30566.c338144349@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#issuecomment-338144349
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the combined version since the project is otherwise build twice.
We prefer shared libraries in nixpkgs. By using `outputs = ["out" "dev" "lib"];` the package can be splitted further to not include the executable. `enableParallelBuilding` did not had an effect in the build - it still used `-j1`. The maintainer thing was just a copy'n'paste error in doubt we can keep both. We can use an alias in `pkgs/top-level/aliases.nix` to link `abc-verifier` to `abc`.
