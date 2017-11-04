From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Sat, 04 Nov 2017 08:41:42 +0000
Message-ID: <31182.c341881197@nixpkgs.nixlore.dev>
In-Reply-To: <31182@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341881197
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And on dropping `CHROOTENV_EXTRA_BINDS`: I'm normally against breaking reverse compatibility, but considering this is a rewrite, the scope of packages that use `buildFHSUserEnv` is very small (currently 5 in tree), it is deprecated in favor of `/host` and  would take around 40 lines of code to implement...

I'm pretty sure we don't break anything by doing that. And @bjornfor who requested that feature initially seems to be OK with it, see https://github.com/NixOS/nixpkgs/pull/16030#issuecomment-224215035.
