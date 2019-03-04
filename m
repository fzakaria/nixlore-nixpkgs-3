From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Mon, 04 Mar 2019 19:13:44 +0000
Message-ID: <49866.c469383284@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-469383284
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krav Hm, looks like nothing by default. There's a bunch of things that has it as an optional dependency, but we don't have any relevant tests for that.

@lejonet has done extensive testing and thinks we're good.

Status: I know of just one problem left, and that's the dashboard module failing to get the version from cherrypy. I suspect it does not in fact get launched with the correct python env, but I need to actually investigate this.
Surprisingly, due to the way the release tarball is made, we're fine on the frontend side, so it really is just the dashboard backend being broken.
