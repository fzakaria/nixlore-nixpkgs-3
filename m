From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: Introduce stdenv.cc.bintools
Date: Mon, 06 Nov 2017 05:31:13 +0000
Message-ID: <30549.c342050506@nixpkgs.nixlore.dev>
In-Reply-To: <30549@nixpkgs.nixlore.dev>
References: <30549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30549#issuecomment-342050506
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I'd like to recap the structure of cross compilation, more like I imagine that than what it realy is.  (Please correct me if I'm wrong.)  Then I'd comment on your proposal.

To support usage of binutils and gcc with their notions of build, host and target platforms, the function that returns *all packages* is parametrized with these three variables.  Let's mean exactly this when we say that each derivation is configured with the platform on which it should be built (**PB**), the platform on which it can run (**PH**), and the platform for which it should generate code when it runs (**TP**).  (Certainly a derivation may in fact be independent from the value of one of these variables.)

Let `A` and `B` be the names of platforms, such as `"x86_64-linux"` and `"aarch64-linux"`.  Then the simplest bootstrap sequence to build a package using gcc with the configuration `A B B` (i.e. `pb=A ph=B tp=B`), so that we could build it on a `A` host, copy it to a `B` host and run there, is:

Stage packages                       | PB  | PH  | TP
------------------------------------ | :---: | :---: | :---:
bootstrap compiler and tools         | N/A | A   | A
cross compiler, build tools          | A   | A   | B
target program, runtime dependencies | A   | B   | B

The bootstrap is downloaded and unpacked using Nix primitives, so its builder does not run any programs (at least from the perspective of Nixpkgs) which makes it independent from the build platform.

However, we don't trust the bootstrap compiler to build programs during the native compilation, and we won't trust it to build the build tools for the cross compilation.  We will introduce another stage, and build the build tools with the native compiler:

Stage packages                           | PB  | PH  | TP
---------------------------------------- | :---: | :---: | :---:
(0) bootstrap compiler and tools         | N/A | A   | A
(1) native compiler, tools for tools for target program                      | A   | A   | A
(2) cross compiler, tools for target program          | A   | A   | B
(3) target program, runtime dependencies | A   | B   | B

(Note that stage 1 tools and stage 2 tools that don't depend on TP — almost everything besides `gcc` and `binutils` — evaluate to the same derivations. However to confirm this Nix has to evaluate each definition twice — once for `A A A` and once for `A A B`.)

To be safe, the builder of a derivation of each stage should run programs only from the previous stage and link to libraries (or save references to programs for use at the run time) only from the current stage, with a few exceptions:

- bootstrap programs may run other bootstrap programs
- the effective previous stage of stage 1 is a composition of bootstrap tools with stage 1 (not just bare bootstrap tools)
- a compiler configured for `A A B` also generates libraries such as ~~`libc`~~ `libgcc` effectively configured for `A B`, so it's fine that the programs in the next stage configured for `A B B` link with them

We can model this pipeline in Nix with nested sets:

- `bootstrap.pkgs` is a set of pkgs in stage 0
- `bootstrap.stage.A.pkgs` is a set of pkgs in stage 1 (configured as `A A A`)
- `bootstrap.stage.A.stage.B.pkgs` is a set of pkgs in stage 2 (configured as `A A B`)
- `bootstrap.stage.A.stage.B.stage.B.pkgs` is a set of pkgs in stage 3 (configured as `A B B`)

To make a derivation for a certain stage, we call its function with `pkgs` that refer to the packages in the current stage, and `buildPackages` that refer to `pkgs` in the previous stage.

`stdenv` is a wrapper for some build tools, so to build a derivation for a certain stage, we should use `stdenv` from the previous stage.

---

@Ericson2314 Overall I'm in favor of option 1.  If I understand the situation correctly, the overhead from using the target `stdenv` (the cache miss contra) is minimal because about everything depends on stdenv.  However, I do not see why `stdenv` should violate the separation of stages and why `callPackage` of the current stage can't just use `stdenv` from the previous stage.
