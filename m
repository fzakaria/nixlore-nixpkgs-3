From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running tests with buildRustCrate
Date: Fri, 19 Apr 2019 10:48:03 +0000
Message-ID: <59177.c484849240@nixpkgs.nixlore.dev>
In-Reply-To: <59177@nixpkgs.nixlore.dev>
References: <59177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59177#issuecomment-484849240
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On thing that is important to me and I would like advice on is having separate derivations for

* A) building the library
* A2) building the binary, depends on A)
* B) building the library with test-config
* C_i=1..n) for each of the different test binaries (depends on B)
* D_i=1..n) running the tests (maybe unnecessary but rerunning the tests should maybe not need a rebuild), depends on C_i

That way, we only do the necessary rustc invocations if something changes during development.

It would still be nice if the derivations could still be created with one function call similarly to `buildRustCrate`. So the options are:

A) Create a new function that returns a attribute set with a bunch of derivations, keyed by e.g. `lib`, `lib_test`, `binary.<bin_name>`, `build_test.<test_name>`, `run_test.<test_name>`, ... This new function could use an extended `buildRustCrate` under the hood.

B) Make `buildRustCrate` behave like A with certain parameters (seems not so nice).

C) Make `buildRustCrate` return a derivation that does all of the above with the right parameters -- having to rebuild, retest everything on change.

I prefer A but I'd like to hear the opinions of more experienced "nixers".
