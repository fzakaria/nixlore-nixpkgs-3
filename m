From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Sun, 06 Jan 2019 05:02:29 +0000
Message-ID: <53440.c451715690@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-451715690
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm? That doesn't seem wrong on the face of it. I did a little thought experiment earlier today to try to tease out how things should work:

Suppose we are running tests in a cross build with wine. We already run `pythonForBuild` with the setup stuff. We would then run a windows python binary with the built library/exectuables, it's tests, both of their dependencies, etc.

Wine runs on the build platform (it's host is our build). It doesn't produce machine code but it it accepts it; so we can say it's target platform is windows, our host. So it's build -> host, i.e. in would-be-called-`depsBuildHost`, i.e. in `depsHostTarget`.

Python in all cases accepts machine code on the same platform as it runs. We could think either it's host = target or say it doesn't have a target (unconstrained target, build hashes not target sensitive). Under the former interpretation (host = target), `pythonForBuild` is a `depsBuildBuild` and regular python is a `depsHostHost`. Under the later interpretation, we are free to assign the target platform to get less "exotic" dependencies. We can put `pythonForBuild` in `nativeBuildInputs` and regular python in `buildInputs`.

The python library "builds" are machine independent in principle, but of course could link windows-specific stuff, so their host=our host. (And then there's cython pipi or whatever). Most of this is again target agnostic, but if it was (say if somebody wrote an Android-targetting forth compiler in Python haha) we have their target = our target. This means `buildInputs` (`depsBuildHost` given fully formulaic names).

So based on the above, `checkInputs` would indeed be `buildInputs`. but also python should be a `buildInput` too, and you said it's a `nativeBuildInput`. So yes something is off. I suppose making it all `nativeBuildInputs` would restore that optional host=target for python interpreters I mentioned, and also make sure it's on the PATH with `strictDeps`. But normal run-time dependencies are `buildInputs`, and given that to the test "executable" normal dependencies and `checkInputs` are all immediate or transitive dependencies of the same sort (wrt platforms), I rather instead keep `checkInputs` as is, but put regular python (for host) in `buildinputs`, and do `PATH=$HOST_PATH:$PATH` to make sure the  binaries can be run.
