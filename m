From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qrencode is packaged twice
Date: Tue, 01 Jan 2019 00:54:35 +0000
Message-ID: <53133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53133
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two different packages build the same source in basically the same way. I think only one of them should exist.

- libqrencode: `pkgs/development/libraries/libqrencode/`
- qrencode: `pkgs/tools/graphics/qrencode/`

Both packages use `https://fukuchi.org/works/qrencode/qrencode-${version}.tar.gz` as their `src`. `libqrencode` sets `doCheck = true` but otherwise neither package overrides any of the build phases. They have somewhat different `buildInputs` but I'm not sure the differences change the way the package builds.

I'm not sure which one to suggest keeping but I'm pretty sure these packages should be merged somehow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53133
