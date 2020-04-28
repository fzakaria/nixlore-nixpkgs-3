From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Tue, 28 Apr 2020 18:39:25 +0000
Message-ID: <85950.c620785177@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-620785177
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I do this is by making a shell like so:

```
with import /home/rick/nixpkgs-aflplusplus {}; {
  qpidEnv = stdenvNoCC.mkDerivation {
    name = "fuzz-env";
    buildInputs = [
      pkgs.clang_9
      pkgs.llvm_9
      pkgs.cmake
      pkgs.aflplusplus
      pkgs.pkg-config
      pkgs.gcc9
    ];
  };
}
```

Note the **pkgs.clang_9**. I've looked at the documentation about this and there are ways to pass these dependencies through, but I wasn't sure if we should do so. It looks like `depsTargetTarget` might be what we need, but there is a disclaimer:

> A list of dependencies whose host platform matches the new derivation's target platform. This means a 1 offset from the new derivation's platforms. These are packages that run on the target platform, e.g. the standard library or run-time deps of standard library that a compiler insists on knowing about. It's poor form in almost all cases for a package to depend on another from a future stage [future stage corresponding to positive offset]. Do not use this attribute unless you are packaging a compiler and are sure it is needed.

s.a.: https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies

Maybe just putting clang_9 in the `buildInputs` would be fine too, not sure about that.

Edit: yeah, I think it should be in buildInputs. Will try shortly.
