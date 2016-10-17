From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Mon, 17 Oct 2016 11:02:19 +0000
Message-ID: <19064.c254177461@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-254177461
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing few applications I found only one thing that could be critical for non-docker containers - `gzip` for `mesos-slave`.
It can't be patched in mesos source because it comes from the `tar` itself https://github.com/NixOS/nixpkgs/issues/13783
I started to do `wrapProgram` and add `gzip` PATH to `mesos-slave`/`mesos-fetcher`/`mesos-containerizer`. It solves `gzip` issue.
But I feel it to be inconsistent to do source patching for some programs and `wrapProgram` for others :/
What do you think about getting rid of `nixos.patch` and replacing all the `substituteInPlace` by `wrapProgram` to add all the runtime dependencies to `PATH`?
