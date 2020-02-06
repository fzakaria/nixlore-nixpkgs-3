From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake setup hook: Allow passing environment variables to cmake invocation
Date: Thu, 06 Feb 2020 02:18:31 +0000
Message-ID: <79302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79302
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CMake settings cann only be properly set using environment variables, such as  `CC`, `CXX`, `CFLAGS` and `CXXFLAGS`. CMake has no CLI argument to do that instead; it is _designed_ to take this from environment variables.

In nixpkgs we don't really support that. You can do e.g.

```nix
{
  preConfigure = ''
    export CLFAGS="-march=haswell"
  '';
}
```

or

```nix
{
  CXXFLAGS = "-march=haswell";
}
```

but this will pollute the entire build environment, instead of being given specifically to CMake's configure phase.

`NIX_CFLAGS_COMPILE = "-march=haswell";` is a workaround, but it is a hack that sneaks flags past cmake directly to the compiler, and I think it should be avoided (it has various drawbacks, such as CMake not seeing what your compiler flag wishes are; see also https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368708826).

In general I think that `CXXFLAGS = "-march=haswell";` is fine for most cases but there may be builds that require it not polluting the environment.

#### Proposal

I propose that we replace

https://github.com/NixOS/nixpkgs/blob/f498ceb6f2b755bafbf8d078243f4ab209224cc6/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L107

by something like

```sh
"${cmakeEnvVarsArray[@]}" cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
```

to allow using CMake as it is intended.

CC @ttuegel @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79302
