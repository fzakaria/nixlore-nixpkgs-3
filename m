From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.poetry: Inherit package from top-level
Date: Mon, 13 Jan 2020 19:16:02 +0000
Message-ID: <77629.c573824368@nixpkgs.nixlore.dev>
In-Reply-To: <77629@nixpkgs.nixlore.dev>
References: <77629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77629#issuecomment-573824368
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `pythonPackages.poetry` derivation is not useful for anything _except_ as a `build-system` as it leaks dependencies in normal usage and barely even that since it has overrides in a `let` block in the derivation which leads to collisions.

The way `poetry` is vendored in Nixpkgs ensures no propagation of dependencies so there is no collisions with the rest of `pythonPackages`.

The only new problem I can think of that comes with this PR is that it _potentially_ introduces a problem if a build _imports_ poetry (as opposed to calling the `poetry` script).
This is already a lot better than the status quo.
