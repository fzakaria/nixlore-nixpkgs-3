From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc844.Diff: build failed
Date: Mon, 14 Oct 2019 12:19:13 +0000
Message-ID: <70961.c541644129@nixpkgs.nixlore.dev>
In-Reply-To: <70961@nixpkgs.nixlore.dev>
References: <70961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70961#issuecomment-541644129
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup 

As far as I know, there are some Haskell tools that need to be compiled with the same version of GHC you are using to compile your actual Haskell project.  There are other Haskell tools that don't need to be compiled with the same version of GHC you are using to compile your actual Haskell project.  Let me describe these two different sets of tools.

### Tools that _do_ need to be compiled with the same version of GHC you are using to compile your Haskell project

These are tools that use the GHC API to load, compile, or type-check your actual Haskell code.

Examples:

- `hie`
- `ghcide`
- `ghcmod`
- `intero`

Since these types of tools directly use the GHC API to compile your code, they _must_ be using the same GHC version your code is using.  You often get these types of tools with `nix-shell` using a `shell.nix` specific to your project.

### Tools that _do not_ need to be compiled with the same version of GHC you are using to compile your Haskell project

These types of tools don't actually load, compile, or type check your code with the GHC API, so they don't need to be built with the same version of GHC you are using for your Haskell project.

Examples:

- `hlint`
- `weeder`
- `brittany`
- `hindent`

Because these tools don't need to be built with a specific version of GHC, they can normally be installed globally.  It is usually fine to just get them from `haskellPackages`, and install them with `nix-env` or `/etc/nix/configuration.nix` in `environment.systemPackages`.

--------------------------------------------------------------------------------------------------

So to answer your question, it should be fine to get `hlint` from `haskellPackages`.

However, if there are other packages that depend on `Diff` you need specifically from `ghc844`, then I think the easiest fix would be to just disable the tests for `Diff` in `configuration-ghc-8.4.x.nix`.
