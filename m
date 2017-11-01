From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: buildFHSUserEnv doesn't work inside sandbox
Date: Wed, 01 Nov 2017 20:21:02 +0000
Message-ID: <31104.c341229664@nixpkgs.nixlore.dev>
In-Reply-To: <31104@nixpkgs.nixlore.dev>
References: <31104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31104#issuecomment-341229664
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thanks! This looks nice, and no Ruby dependency.

BTW, just commenting out line 45 in `chroot-user` script (one that raises the exception) solves the issue. Probably makes sense to mount `/run` and `/sys` only if available.
