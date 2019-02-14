From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lot of applications marked "linux-only" are also compatible with darwin
Date: Thu, 14 Feb 2019 17:03:21 +0000
Message-ID: <55770.c463707149@nixpkgs.nixlore.dev>
In-Reply-To: <55770@nixpkgs.nixlore.dev>
References: <55770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55770#issuecomment-463707149
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The 100 packages I mention were built on my mac this afternoon, but I didn't try to run them, I hoped the checkPhase did the job

2. Some programs I tried were playing with groups, runc, docker etc so it is obvious they won't build on a mac.

In fact my filter is based on the grep searches in the pkgs directory and then I try a nix-build on them. I would love to replace the grep phase with a more clever traversal of the nix expression to be more lenient on the `meta.platforms` and `meta.broken` values (and I hope it would also let us distinguish the real "linux-only" packages, but I wanted a quick-poc.
