From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sun, 04 Feb 2018 17:50:31 +0000
Message-ID: <34387.c362925413@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362925413
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Apparently tar does indeed keep timestamps -- immediately after unpacking everything is still correct. I'm currently trying to figure out when the timestamps are updated.

There is a fix for this: Just tell make to rebuild everything. I think thats cleaner anyways, even though it'll take a bit longer. Alternatively avoid changing the timestamps.

I'm still interested in whats causing the timestamps to be so consistently the same for me (succeeds every build) and some others here.
