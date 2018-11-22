From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Thu, 22 Nov 2018 20:30:34 +0000
Message-ID: <50765.c441115905@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-441115905
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On above SO question I got pointed to https://github.com/bazelbuild/bazel/issues/5265, which is now temporary stalled, but acknowledges that the set of "small utilities" is not well defined.

We can keep adding implicit tools used in Bazel rules to the Nix derivation, but I suspect there needs to be a cutoff. Without doing some hard-core grepping on big public Bazel repos, I don't know for example if `git` is a reasonable addition. (In the mean time I ran into `bison` and `flex` as well, just to illustrate).

Or, a different point of view could be, if a tool is likely to be present in a baseline Nix install (if there's such), it's ok to be included in the derivation.
