From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchbower: ability to fetch local package
Date: Tue, 18 Oct 2016 11:45:59 +0000
Message-ID: <19644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19644
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[bower2nix](https://github.com/rvl/bower2nix/issues/7) now supports parsing relative paths such as `../foo` in `bower.json` dependency specification.

I wonder how we should support that in `fetchbower`? Or maybe it's more feasible to chain `buildBowerComponents`, but somehow `bower2nix` should support that then.

The common use cases:
- two bower packages in the same source repository
- private git repositories that would need authentication logic, it's easier to use git submodules and thus we have again a relative path dependency

cc @rvl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19644
