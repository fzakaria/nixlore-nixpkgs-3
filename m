From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Mon, 19 Nov 2018 21:39:09 +0000
Message-ID: <50765.c440050798@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-440050798
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthewbauer I don't think so. The rule actions are not meant to depend on just anything that happens to be found on the `PATH`. That would make the build less hermetic and hurt reproducibility. Upstream Bazel has a hardcoded `PATH=/bin:/usr/bin` for its "strict" action environment. That's pretty much the empty environment on NixOS, so in Nixpkgs we also hardcode a `PATH`, just a different one. Unlike in upstream Bazel, we can enforce that our special chosen hardcoded value only exposes a core set of utilities assumed to be universally available.

But, there's no way to specify what software you're using. Nix can handle this for you, but only if you don't clear the PATH variable. I think the idea that clearing PATH somehow makes things more reproducible is kind of silly. You could have /usr/bin filled with nonstandard binaries in the same way you could fill PATH with nonstandard directories. Assuming all of these commands exist in /usr/bin is breaking portability to not only NixOS but also BSDs where GNU tools are conventionally put in /usr/local/bin. Nix* ecosystem has been working for a long time to prevent tools from hardcoding /usr/bin/ paths. It's really annoying that Bazel seems to go out of its way [to hardcode these paths](https://github.com/bazelbuild/bazel/search?q=%2Fusr%2Fbin&unscoped_q=%2Fusr%2Fbin). At the least, we need some way to override this annoying behavior for non-FHS systems.
