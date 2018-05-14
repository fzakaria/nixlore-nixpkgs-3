From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 07:21:36 +0000
Message-ID: <40424.c388720576@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-388720576
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a big breaking change

Yeah I'm not convinced it's the best way to go.

> there are other ways to work around this problem that potentially need less patching. Like creating a binary wrapper instead of script one.

Good idea!

> I'm not sure I understand this one. Even in a pure shell, Bazel uses the grep, sed etc provided by `customBash`. Do you have an example where this is not the case?

`customBash` doesn't provide those tools, it only provides `coreutils` I think:
https://github.com/NixOS/nixpkgs/blob/f53d22edd68112b2a269539e00fdb5bbb45ae379/pkgs/development/tools/build-managers/bazel/default.nix#L34
It's true that the Bazel build does use `sed` and other tools, so there might be something I'm missing for `customBash` to be able to find them, maybe `stdenv.shell` already includes all tools available to nix derivations? In which case why is coreutils specified explicitly?

> that could make builds non-reproducible depending on whether the user uses Bazel through Nixpkgs or not.

Builds with Bazel are already non-reproducible if you switch the installation method: Bazel installed with Nix will use binaries from the Nix store, including java and gcc, and Bazel installed from other package managers will use binaries installed in the system, whichever they might be.

> Why do you think this would be the "correct" thing to do? 

This lets you define the environment you're running Bazel in in your Bazel build definitions instead of relying on the environment specified in the Nix derivation: it would be quite strange if you had access to some tools but not others. For example assuming I understand `customBash` correctly you wouldn't get access to `sed` and `grep` and `awk`, which Bazel's own build definitions assume you have access to. On the other hand we could use the Nix stdenv as a baseline maybe.

> we try to avoid `use_default_shell_env=True` like the plague

Yeah `use_default_shell_env=True` on its own is very problematic and can cause non-deterministic builds, but you can use it safely with `--experimental_strict_action_env` and `--action_env`.

--- 

The big difference between the wrapper and absolute paths approaches is the environment Bazel runs actions in by default:

1. **Wrapper:** bash and coreutils and possibly grep, sed, awk, tar, gzip, bzip2, xz, zip, unzip, perl, ???
2. **Absolute paths:** bash

Note that in the first case the actions should use binaries from nix, so assuming you pinned the nixpkgs commit, you should get reproducible builds.
