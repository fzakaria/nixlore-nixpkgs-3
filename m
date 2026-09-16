From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/quake3-server: add default baseq3
Date: Wed, 16 Sep 2026 21:12:02 +0000
Message-ID: <551446.r5228245833@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446#pullrequestreview-5228245833
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260916211202.Wq_jJ8xlg2q7sYgVmU-482aLLPXbBzzoBIdyUliM7jQ@z>

Honestly, I am not a fan of defaulting to demo, because it seems like the UX is going to be:

1. Enable quake in config
2. Apply config
3. Run quake
4. Realize it's demo, figure out how to change it
5. Edit config
6. Apply config again

Personally, I would have preferred it to fail in step 2 (perhaps with a helpful error message explaining how to run demo).
Similarly, I think a dedicated `*-demo` package could come in handy here.

All that said, I also see value in defaulting to demo and don't object to this change. 
What functionality is missing from the demo version?
