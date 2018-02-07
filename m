From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 07 Feb 2018 17:16:40 +0000
Message-ID: <34387.c363842056@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363842056
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched through the issues a bit. I think https://lists.gnu.org/archive/html/bug-guix/2013-01/msg00041.html is a good summary.

However I still don't get why `nix` doesn't simply link `stdenv.shell` to `/bin/sh` -- it probably has something to do with bootstrapping?

Back to the issue: before the error, the shebang of `generate-cmdlist.sh` is patched to `/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh`. Doesn't that indicate that normal bash is used here, not busybox?
