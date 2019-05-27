From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 20:23:32 +0000
Message-ID: <62128.c496299270@nixpkgs.nixlore.dev>
In-Reply-To: <62128@nixpkgs.nixlore.dev>
References: <62128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128#issuecomment-496299270
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah that would be possible, although a bit hacky. But we don't actually know how many cores it gets>?  > built with, and if this is just 1, then this won't help anything, I think.

It probably would still help on Hydra since jobs are often run with j>10, which results in 10 or more tests running in parallel each consuming 2-4 CPUs. 

I am OK with increasing the timeout to resolve the issue.
