From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup-hooks: Add autoPatchelfHook
Date: Thu, 01 Feb 2018 22:22:10 +0000
Message-ID: <34506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34506
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally wrote this for packaging proprietary games in [Vuizvui](https://github.com/openlab-aux/vuizvui) but I thought it would be generally useful as we have a fair amount of proprietary software lurking around in nixpkgs, which are a bit tedious to maintain, especially when the library dependencies change after an update.

So this setup hook searches for all ELF executables and libraries in the resulting output paths after install phase and uses `patchelf` to set the RPATH and interpreter according to what dependencies are available
inside the builder.

For example consider something like this:

```nix
stdenv.mkDerivation {
  # ...
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [ mesa zlib ];
  # ...
}
```

Whenever for example an executable requires `mesa` or `zlib`, the RPATH will automatically be set to the lib directory of the corresponding dependency.

If the library dependency is required at runtime, an attribute called `runtimeDependencies` can be used to list dependencies that are added to all executables that are discovered unconditionally.

Beside this, it also makes initial packaging of proprietary software easier, because one no longer has to manually figure out the dependencies in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34506
base-commit: 78a17f5765f24ae24ee87224dad16862451295d2
