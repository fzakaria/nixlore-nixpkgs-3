From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 02 Apr 2020 07:23:53 +0000
Message-ID: <84072.c607669558@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-607669558
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How much does does it take to build python with and without?

On my desktop, building `python3` with these changes takes 295s (4m55s). On master (at commit 199276815), it takes 101s (1m41s).

That's with significant parallelism available, and so the majority of the additional wall-clock time is for running the profiling task, which runs without parallelism; that step contributed 133s (2m13s).
