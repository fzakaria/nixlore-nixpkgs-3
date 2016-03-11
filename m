From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Fri, 11 Mar 2016 03:32:17 +0000
Message-ID: <12719.c195163687@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-195163687
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm the above segfaults in vlc (on start) and gvim (on exit) using the "nvidia" driver on master, which are due to a segfault in "__eglTeardownVendor" from libEGL provided by the nvidia-x11 package according to valgrind.
