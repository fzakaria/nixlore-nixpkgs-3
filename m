From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 19:16:35 +0000
Message-ID: <61253.c606821054@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606821054
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure yet how this relates to the whole python environment generation process but I guess it makes sense such that python packages all come from one global scope, not individual package-local scopes.

Thats correct, the shell hooks for python packages in nix will add themselves and all transitive dependencies to PYTHONPATH. This is why its not really feasible to have to two major versions of the same packages in nixpkgs. Python will only import one of them, so some packages will experience breakages.

This is mitigated with `buildPythonApplication` which has these shellHooks removed, so it doesn't add it's dependencies to a user's/build environment.
