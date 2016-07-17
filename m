From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Sun, 17 Jul 2016 17:20:21 +0000
Message-ID: <13470.c233192886@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-233192886
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about creating a wrapper script that runs `less -R` and set PAGER to that? This way, we avoid the issue of programs failing because the environment variable contains arguments, yet we still pass the argument.
