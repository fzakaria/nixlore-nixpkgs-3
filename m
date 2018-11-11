From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper should use runtimeShell, not $SHELL, for cross-compilation
Date: Sun, 11 Nov 2018 18:48:49 +0000
Message-ID: <50244.c437694431@nixpkgs.nixlore.dev>
In-Reply-To: <50244@nixpkgs.nixlore.dev>
References: <50244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50244#issuecomment-437694431
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc sure, but you should be using `buildPackages` for wrappers that will be used in build context, in which case `runtimeShell` would be the build machine runtime shell.
