From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 05:58:46 +0000
Message-ID: <40424.c388705387@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-388705387
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using the `customBash` hack is harder to maintain, but it's also using dependencies correctly: unrelated to the `customBash` see how the build is now forced to use the correct versions of `grep`, `sed`, etc, and the compiled binary references the correct paths for the tools it uses: this is hard to do with `PATH` manipulation because Bazel will drop environment variables to do its own sandboxing, and relies on certain tools existing in `/bin`, `/usr/bin`, or bash being able to find them without propagating `PATH`.

Note this also means the projects being built with Bazel after the hack is removed will have to configure the build correctly using `--action_env` and `use_default_shell_env=True`, as is being done for Bazel in the patch.
