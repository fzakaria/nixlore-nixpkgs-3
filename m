From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix binutils on darwin when cross compiling
Date: Mon, 21 Oct 2019 07:04:46 +0000
Message-ID: <68399.c544378447@nixpkgs.nixlore.dev>
In-Reply-To: <68399@nixpkgs.nixlore.dev>
References: <68399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68399#issuecomment-544378447
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Change the target branch to `staging` rather than `master`. Rebase accordingly to not drag in unrelated commits.

2. Delete the `} // lib.optionalAttrs (stdenv.targetPlatform != stdenv.hostPlatform && stdenv.buildPlatform.isDarwin) {` line so `CXXFLAGS` is always set.
