From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grive2: init at 0.5.0
Date: Mon, 21 Mar 2016 17:21:15 +0000
Message-ID: <14095.c199385523@nixpkgs.nixlore.dev>
In-Reply-To: <14095@nixpkgs.nixlore.dev>
References: <14095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14095#issuecomment-199385523
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think the version of binutils in stdenv and the one you're passing in would be the same. The stack trace does not indicate a run-time linker error, looks to me more like an uncaught exception.

To elaborate (I apologize if you already know this): The purpose of stdenv is to provide an environment for the builder script. Adding something to `buildInputs` generally means that any binaries are added to `PATH`, any libraries are added to the linker path, and so on, so that the compiler and other tools necessary to perform the build can make use of it. This is why adding stdenv to the inputs ought to be redundant, it shouldn't add anything not already present in the builder environment.

To elaborate even more: adding someting to `buildInputs` is not a mechanism for directly controlling the run-time dependencies of an executable (or build production, more generally). Because all store paths are unique, nix actually scans the output productions for store paths and uses that information to compute a precise listing of run-time dependencies (aka the closure). Inputs only end up in the closure if the build process ends up writing their paths into the productions (or you write the path somewhere in the output manually or create a link). Nix knows what dynamic libraries an executable needs because their paths are written into the executable at build-time. Now, a build script may falsely ignore a missing run-time dependency (i.e., hasn't been added to inputs and so is unavailable in the build environment), creating an executable that doesn't have all its required libraries in its run-path, resulting in a crash when the symbol(s) in question are resolved during execution, but that doesn't appear to be the case here.
