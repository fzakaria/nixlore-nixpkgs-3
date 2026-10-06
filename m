From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 15:36:50 +0000
Message-ID: <570735.c6019790985@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#issuecomment-6019790985
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006153650.FGuesYKEvUCEY0588zHkWSKE8iIqQwHSWmoZLwwvJfA@z>

@GaetanLepage Thanks for the review! I have reviewed `doc/languages-frameworks/python.section.md` and implemented your recommendations. I'm running lnxlink on my main machine, and with the new changes it is all working well like before.

I have added an extra commit to fix the issues instead of amending every previous commit. When the review is done I'll amend them all to match what was agreed at the end of the review.

Splitting the PR in several smaller ones would create lots of dependencies between them. Also, this review you just gave me would be repeated over 9 PRs. Those are not complex packages, I believe we can work on them all at once.

One detail I noticed that I could change, but that makes the package easier to use, is regarding `optional-dependencies`. The way I built it makes it easy to add dependencies that lnxlink uses frequently in its module, but they are not defined in package metadata, and that doc says:

>  The `optional-dependencies` attribute should only be used for dependency groups as defined in package metadata.

I could rename it to `passthru.moduleDependencies`, do you think that would be better, even if not being a standard name?

Or I could remove it, keep `extraPythonPackages`, and work on those modules from the home-manager module later, at the cost of being more error prone from the user side (somebody could mistype a name).

Right now with `optional-dependencies` it is super easy, using it like so:

```nix
      extraPythonPackages =
        _: with pkgs.lnxlink.optional-dependencies; audio_select ++ docker ++ gpu ++ idle ++ media ++ wifi;
```

And it would change to something like:

```nix
pythonModules = [ "gpu" "idle" ... ]
```

What do you think?
