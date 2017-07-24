From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Mon, 24 Jul 2017 07:06:07 +0000
Message-ID: <18995.c317336972@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-317336972
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not immediately obvious to me how that gives the correct behavior (i.e. no involuntary -O2) for nix-shell.

Here are my thoughts:

If I install `gcc` as a `systemPackage` in NixOS, I shouldn't then have to stuff `export hardeningDisable=all;` in my profile to ensure that I get the expected result when I'm building with e.g. my IDE. In reallity, it's more complicated than that, as there are many scenarios where env vars are dropped (e.g. `sudo`), and I'd have to work around each of those cases.

However, for `nix-shell`, this isn't a bug -- things are working as intended. As @edolstra says:

> It's not desirable to have `nix-shell` behave very different from a regular build.

If you want to use `nix-shell` simply to bring a bunch of dev tools/libraries into your environment, and not necessarily because you want to replicate the build environment of a package, then the solution is straight-forward: add `hardeningDisable = "all";` to your `shell.nix`. Here's (a rather minimal) one from a recent project:
```nix
with import ~/src/nixpkgs { };

let
  # from TARGET_RECIPES
  deps = [
    c-ares
    backward-cpp
    libevent
    pythonPackages.gcovr
    gtest
    gperftools
    http-parser
    /* lightstep */
    nghttp2
    /* libnghttp2 */
    protobuf3_2
    tclap
    rapidjson
    spdlog
    boringssl
  ];

in

runCommand "dummy" {
  hardeningDisable = "all";
  buildInputs = [
    bazel
  ] ++ deps;
  shellHook = ''
  '';
} ""
```
I suspect most people are reporting here because they're running into issues with the gcc wrapper installed globally, rather than within `nix-shell`. To prevent future headaches for `nix-shell` users, we should provide a warning in the docs where `nix-shell` is introduced.

> Also, as @edolstra said:
> > However: The real issue here is that add-hardening.sh adds -O2 after the user's CFLAGS. So you might think you're building with -O3, but you're not. That's a pretty critical bug...

I'll also try to address that too, thought I haven't decided how exactly. Perhaps I can make the logic be: if passed `-ON` where `N < 2`, add the `-O2`; else leave the commands as is. Thoughts?

First, off to bed ;)
