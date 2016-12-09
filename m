From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Fri, 09 Dec 2016 13:38:30 +0000
Message-ID: <21016.c266015635@nixpkgs.nixlore.dev>
In-Reply-To: <21016@nixpkgs.nixlore.dev>
References: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016#issuecomment-266015635
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understood the `DYNAMIC_ARCH` flag should yield binaries for all targets anyway, so I don't really understand why I need to pass that flag. However without the flag I get a build error and the build travis-file in the openblas repository also uses the same approach, so while not pretty it seems a reasonable fix to me. On the other hand it seems to me as a kind of impurity if the build depends on the cpu-microarchitecture and we want to get rid of those impurities.
