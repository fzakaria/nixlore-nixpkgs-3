From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenHAB: packages and module
Date: Mon, 21 Oct 2019 02:07:44 +0000
Message-ID: <55364.c544321370@nixpkgs.nixlore.dev>
In-Reply-To: <55364@nixpkgs.nixlore.dev>
References: <55364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55364#issuecomment-544321370
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to put up a package which fetches the stable ZIP and patches AWK/Java/bash paths, then a module file which writes up a service config, and all this loads and runs but-- it wouldn't open any HTTP/HTTPS ports for listening, only the control port which it uses for shutting down or whatever. Based on the logs, it gets stuck on startlevel `100`. Will be trying to dig this further. I attribute the trouble to the fact that native OpenHAB folder structure is a total mess of R/O, one-time-config, and full R/W userdata folders, so it won't run off the `/nix/store/...` path for sure; I've overridden the paths I felt relevant (to go under `/var/lib`, `/var/log`, and `/run`, but something isn't firing up, and it won't tell it right away.
