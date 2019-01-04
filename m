From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Fri, 04 Jan 2019 15:46:07 +0000
Message-ID: <46842.c451480872@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-451480872
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `overrideDerivation` is used to override the call to `derivation`
- `overrideAttrs` is used to override the call to `stdenv.mkDerivation`
- `override` is used to override the last function call. Often this will be the `callPackage` call.
- `overridePythonAttrs` is used to override the call to `buildPython*`.

@alyssais what you are interested in, `overrideArgs`, is having a standard call to `build*Package` functions.

The `buildPython*` function calls `stdenv.mkDerivation` with a modified set of arguments that were passed to itself. In the case of Python packages there is no valid reason for using `overrideAttrs` anymore. Seeing that, and assuming it's the same for other `build*Package` functions, we could say these `build*Package` functions should simply use `overrideAttrs` for overriding the call to them.
