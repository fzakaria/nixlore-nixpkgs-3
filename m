From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Wed, 04 Jul 2018 16:27:45 +0000
Message-ID: <43021.c402521920@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-402521920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increased memory usage (as reported in https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402495898) isn't necessarily a problem.  Normal caveats of measuring memory usage of GC'd code apply-- boehmgc quite understandably is likely less aggressive about collecting at a given heap size when using the large config.  While this could be tuned I'd suggest leaving it as-is and only worrying about what happens when memory is limited.

Maybe run a number of large builds for varying maximum heap sizes and measure heap usage and total execution time? Might be a simpler way to investigate but that's at least easy to try :).
