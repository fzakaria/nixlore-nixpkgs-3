From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 23:16:01 +0000
Message-ID: <45013.c413369131@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413369131
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same

You mean sage? They use openblas. I would guess (going from that I haven't heard of plain `blas` before) that atlas is probably more performant. But either way, working on darwin is better than not working on darwin.

Just add an issue to fflas-ffpack's github page explaining that the build fails on darwin with openblas while it succeeds on linux with openblas and on darwin with another blas. Link to this issue and especially your error logs. They may have insight that is obvious to them but not to us. Then you can link the upstream issue to the place where you conditionally use another blas for darwin.
