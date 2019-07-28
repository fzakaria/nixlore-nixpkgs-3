From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust: fix building in debug mode
Date: Sun, 28 Jul 2019 05:01:03 +0000
Message-ID: <63666.c515733293@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666#issuecomment-515733293
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CARGO_TARGET_DIR sounds better then relying on releaseDir which is nixpkgs specific

So the thing is we'll presumably need something nixpkgs specific anyway, since the point of `$releaseDir` is to point to where to get outputs; `$CARGO_TARGET_DIR` on the other hand only points to the root under which there's still `$CARGO_TARGET_DIR/${hostPlatform.config}/$buildType` (also hostPlatform.config is subtly incorrect on many platforms) so... some variations:

1. Set up CARGO_TARGET_DIR to be absolute and provide releaseDir as relative to it: `$CARGO_TARGET_DIR/$releaseDir`.
2. Set up CARGO_TARGET_DIR to be absolute but provide releaseDir as relative to pwd/$sourceRoot, so unless you've chdir'd you can just refer to `$releaseDir`
3. Set up both as absolute paths.

(I'm not going to suggest relative `CARGO_TARGET_DIR` because cargo is inconsistent and setting it to anything disables its usual heuristics regarding where to put the path; `"target"` is not the same as it being unset, and things just get messy if derivations chdir...)

I'm still pretty indecisive about the details but just pushed the following:
- CARGO_TARGET_DIR is set via .cargo/config because it seems like a more noncommittal way to go right now, though I don't really have any problem setting it to an absolute path and exposing it to derivations.
- releaseDir is relative to pwd (expected to roughly be sourceRoot)
- `target/release` is symlinked to `$releaseDir`, though all uses of it should be removed from nixpkgs so this is just for backwards compatibility
- set up the cargo and cc-rs env vars for the whole derivation, if we're going to cause rust rebuilds may as well fix the cross compiling environment up a bit.
