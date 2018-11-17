From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Sat, 17 Nov 2018 22:05:09 +0000
Message-ID: <50323.c439650943@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439650943
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's not hurting anything too much. My main rationale is that you should use as few dependencies as possible. Make is an implicit dependency on anything that use stdenv. Might as well use that when it is available.

It would definitely be nice if we could do some bootstrapping and avoid the build-time python dependency. Basic shell scripts could probably work? A static executable doesn't seem very cross platform though.

Anyway, I've opened a separate PR that adds the checPhase in the ninja setup hook:

https://github.com/NixOS/nixpkgs/pull/50527
