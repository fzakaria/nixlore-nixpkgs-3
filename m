From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Mon, 19 Nov 2018 22:12:46 +0000
Message-ID: <50765.c440060563@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-440060563
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're misunderstanding how Bazel uses `PATH`. The BSD's *do not* put standard tools like `awk`, `grep` and `find` in `/usr/local/bin` (these don't need to be GNU). They go in `/bin` or `/usr/bin`. Bazel *does not* want to pick out just about anything from `/usr/bin`. Just some core tools (i.e. coreutils + a few other small things). Everything else, it is assumed, will be part of the build, one way or another (therefore not to be found in `/usr/bin`). You *can* ask Nix to handle extra external dependencies not part of the build, via https://github.com/tweag/rules_nixpkgs. This is a better solution than putting everything in a nix-shell, and running Bazel from inside the nix-shell who will grab what it wants from the `PATH`, because Bazel with rules_nixpkgs Bazel can interleave downloading and building, and also downloading only exactly what is necessary for building the particular target that was given to Bazel.

For those few tools that Bazel wants to find in `/usr/bin`, it's easy enough to patch that path to point to where these specific tools are in Nixpkgs. If I understand you correctly, you're saying that actions should always use whatever was `PATH` at the point where the `bazel` command is called. I don't understand what would be gained though. And it's a lot harder to do.
