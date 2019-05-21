From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Tue, 21 May 2019 03:46:05 +0000
Message-ID: <37369.c494228471@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-494228471
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there's a static executable that wants to work on all Linux platforms, how can it find OpenGL in such a way that it will find the correct version on NixOS?

I think this is a valid point. I'm working on a game and I'm looking to do static linking to maximize portability between distros. A common practice when distributing games is to dlopen libGL to fetch all the available opengl function pointers.

It seems like this assumption is no longer valid? If I was a game developer attempting to target most linux distros what would I do? Please don't say steam runtime :|
