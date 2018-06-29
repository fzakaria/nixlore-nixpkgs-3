From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Fri, 29 Jun 2018 07:28:55 +0000
Message-ID: <40689.c401272391@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401272391
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned nixHacks off, but I think caching or sandboxing is not the cause of my errors. Bazel seems to react on setting `CC` and `CXX` correctly. Regarding your options:
 * `--action_env` doesn't seem to work in tensorflow's case because TF prepends `exec env - PATH=... PWD=... ` to every action, so the environment is almost empty at the time of GCC execution. This is not a bazel problem.
 * `--copt` and `--linkoopt` might help but unfortunately, it looks like they ignore extra `-U_FORTIFY_SOURCE`

Looks like this problem was very carefully planted :) I'll continue trying to wrap GCC in a way that disable hardening. Passing unwrapped CC cause some problems with `execve` which I don't understand yet.
