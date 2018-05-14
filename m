From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 21:56:14 +0000
Message-ID: <40424.c388975874@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-388975874
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's true that the Bazel build does use sed and other tools, so there might be something I'm missing for customBash to be able to find them, maybe stdenv.shell already includes all tools available to nix derivations?

From what I can tell `sed`, `grep` and the like are only used in tests or other scripts not executed during build time of Bazel itself. I haven't tried running the tests, but for this reason, I'd be surprised if they work.

Now, Bazel might use `sed` from the user's `PATH` when building a user project, since `PATH` is not expunged. It might also use whatever `gcc` it finds on the path. Maybe not ideal, but that's a larger change to consider and not a blocker to upgrading to bazel-0.13.

> Builds with Bazel are already non-reproducible if you switch the installation method: Bazel installed with Nix will use binaries from the Nix store, including java and gcc, and Bazel installed from other package managers will use binaries installed in the system, whichever they might be.

Different kind of reproducibility. I guess I should have said "portability" instead. Ultimately, as a rule author, I don't want to have to write rules in one way when in Nixpkgs (which I can't detect reliably) and another elsewhere. As a developer, I don't want my users to have to pass extra flags on the command-line, or not, depending on their distribution. It's unclear to me whether that's still the case with your proposed changes. In any case, I submit that these are interesting changes but ought to be considered in a separate PR.
