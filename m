From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Scylladb: fix build under sandboxing
Date: Wed, 09 Oct 2019 23:49:08 +0000
Message-ID: <70576.c540253011@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576#issuecomment-540253011
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the manual](https://github.com/scylladb/scylla/blob/master/HACKING.md)

> Note: Compiling Scylla requires, conservatively, 2 GB of memory per native thread, and up to 3 GB per native thread while linking. GCC >= 8.1.1. is required.

...so I think in this case we could reduce the `-j` somehow accordingly to the available memory on the system. However I would advocate doing that in a separate PR, as this PR is already an incremental improval on the build.
