From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Sat, 19 Nov 2016 21:57:24 +0000
Message-ID: <20531.c261742378@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261742378
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do the KDE-related dependencies have to go in propagatedBuildInputs?

So the wrapper can find the runtime dependencies. Also resolves dependencies between CMake modules. ATM the `kdeWrapper` invocations are doing almost nothing.

> The problem with developing against master is this often leads to enormous rebuilds. Building kdepim already takes about an hour in total.

Can you at least cherry-pick the changes to `pkgs/development/libraries/kde-frameworks`?
