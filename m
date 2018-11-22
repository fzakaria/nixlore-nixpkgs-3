From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Thu, 22 Nov 2018 22:09:54 +0000
Message-ID: <50765.c441126964@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-441126964
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found in Kythe repo. Git is called in `check.sh` from https://github.com/kythe/kythe/blob/77e1360beca7903bc97728097d2c5e1b82204092/tools/modules/BUILD#L27. Bison&flex are used in https://github.com/kythe/kythe/blob/e410fa74554d7d024d0080ec7748d6bf85428512/tools/build_rules/lexyacc.bzl, for example.

I agree `git` would be excessive to add. Maybe it's easiest to roll a customized derivation for Bazel for such one-offs. But if Kythe were to be built with Nix (well, I don't really want, just in case), I assume we would need nix-side patches to properly source these tools.

Maybe there could be a `NIX_BASH_PATH` env var that lets dynamic setting of these tools. It wouldn't go against hermetic builds (at least when combined with Bazel), as Bazel by default doesn't pass any env to the commands. You have to specify `--action_env=NIX_BASH_PATH` (and `--test_env` as well) flag to `build` which makes the usage kind of explicit.
