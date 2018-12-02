From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Sun, 02 Dec 2018 00:31:58 +0000
Message-ID: <51344.c443470483@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-443470483
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We currently do not build mathplotlib with any backend.

You mean interactive backend. There are, of course, working non-interactive backends (e.g. agg).

We are already unconditionally providing "MacOSX" backend on macOS, so it should be fine to have a working interactive backend on Linux too. And since macOS already has one, it doesn't need tk enabled by default.
