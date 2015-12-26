From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Avoid depending on gcc for the darwin build
Date: Sat, 26 Dec 2015 12:14:50 +0000
Message-ID: <11949.c167319956@nixpkgs.nixlore.dev>
In-Reply-To: <11949@nixpkgs.nixlore.dev>
References: <11949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11949#issuecomment-167319956
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit more testing. Got this bo build on NixOS and Darwin. With the last update I changed CC in the wrapper script, so that it will only set a value as a default if no value is set. Found this during experiments with the bootstrapping code for a version update from @ThomasMader where the makefile calls dmd with CC set to clang++.

That's as good as I can get if for the moment. Hope that's good enough for the moment.
