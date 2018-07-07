From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 03:04:19 +0000
Message-ID: <43018.c403184167@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403184167
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrahamcOfBorg build bazel-deps

You will need to apply for this by sending a PR to https://github.com/NixOS/ofborg (see other PRs).

@GrahamcOfBorg build bazel-deps

> I'm not sure where the cache would be reused from though, as the directory where nix builds is temporary isn't it?

Nix builds in a clean directory. Bazel may be guessing your home directory from your user id, or it may be communicating with the already running daemon. You may (or may not) be able to affect this by setting some environment variables (such as `HOME`, `XDG_CACHE_HOME`). Please try to figure this out.
