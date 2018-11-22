From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Thu, 22 Nov 2018 10:44:06 +0000
Message-ID: <50765.c440989653@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-440989653
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes:

> For those few tools that Bazel wants to find in /usr/bin, it's easy enough to patch that path to point to where these specific tools are in Nixpkgs.

By patching you mean replacing `foo` invocation in the `BUILD` file with an actual nix-env path for `foo` , or properly sourcing the tool using `rules_nixpkgs` and then patching to use that as a dep?
