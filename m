From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Wed, 02 Jan 2019 02:39:10 +0000
Message-ID: <49206.c450778253@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-450778253
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use `buildFHSUserEnv` to build a chroot environment to run `stack`.  This has enabled me to workaround the error from above and successfully build [termonad](https://github.com/cdepillabout/termonad) on NixOS using `stack`.

Here's the PR where I add the derivation using `buildFHSUserEnv`:

https://github.com/cdepillabout/termonad/pull/101
