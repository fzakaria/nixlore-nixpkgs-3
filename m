From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Wed, 05 Oct 2016 14:59:46 +0000
Message-ID: <19255.c251700516@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-251700516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, its annoying. Its understandable why we have both, and it should be easier to have packages using `pythonFull`. I have a PR around here where I introduced package sets for that as well. Due to how these extra modules are implemented it wouldn't take any extra time to build these package sets.

Anyway, because there's already a couple of issues on this topic (have a look at the placeholder issue which I keep up to date https://github.com/NixOS/nixpkgs/issues/1819) , I would like to close this one.

---

> If I refer to it by ${pythonPackages.mypackage}bin/myscript, I get an error that dbm isn't available (no mention of pythonFull in the error). After that, it's not at all obvious to me how to replace the python that gets hardcoded into the shebang with pythonFull, and this is after I poke around the nix files for a while. Also, due to the wrapper script, it's not easy at all to explicitly run the script by running pythonFull against which myscript, because it's not a python script.

This is a different issue, and is about how we use wrappers on Nix. We shouldn't explicitly construct wrappers in phases like we do now, but instead describe what kind of paths should be set. Then, whenever an environment is constructed, the wrappers are build. For this reason I want to get rid of building wrappers in `buildPythonPackage`/`mkPythonDerivation` and always use `python.buildEnv`. But that also means running the tests in a separate env, etc.

> Ultimately though, I wouldn't expect any newcomer to Nix to have any clue what to here, or even how they'd figure out why dbm, which is generally shipped with python, doesn't import in the first place.

at which point they either ask someone what's going on, or check the Nixpkgs manual which describes this issue. Okay, its not easy to find, but its there.

---

Edit: 

> Due to how these extra modules are implemented it wouldn't take any extra time to build these package sets.

That claim of mine is incorrect. pythonFull is one store path with the modules in it.
