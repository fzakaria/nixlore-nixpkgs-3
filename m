From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 13:20:43 +0000
Message-ID: <83667.c605634694@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605634694
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe. Imagine we go create Python packages with `pkgsStatic`. Both use `propagatedBuildInputs`, but for different purposes. How do you distinguish? 

The whole file is not needed here in case of `pkgsStatic`, the `stdenv` recurses without it if I am correct. The file is used in case of e.g. interpreted languages but even there its a simplified solution.

Possible solutions
1. keep using propagation but put it in a separate output, `dev`
2. remove the file with a hook
3. new attribute that `propagateBuildInputs` sets, that we recurse in, as is partially done for Python with `requiredPythonModules`.

1 and 2 will break other use case of `propagatedBuildInputs`, though likely they also shouldn't be using it.
