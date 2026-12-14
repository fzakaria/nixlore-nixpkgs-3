From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sccache: 0.19.0 -> 0.21.0, enable tests, modernize
Date: Mon, 14 Dec 2026 18:04:16 +0000
Message-ID: <601084.c7708900591@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084#issuecomment-7708900591
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PGO reproducibly
> 
> What is that?

Since 0.20.0, upstream produces its release binaries with [a script](https://github.com/mozilla/sccache/blob/main/docs/PGO.md) that runs an instrumented version of sccache on the test suite, and then rebuilds sccache optimized for that profile. It isn't reproducible because the training run is multithreaded, uses `HashMap`, etc.
