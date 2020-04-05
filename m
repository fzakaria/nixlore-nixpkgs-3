From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 05 Apr 2020 20:12:21 +0000
Message-ID: <56255.c609475176@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-609475176
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifying `root` as a user likely requires special handling.

That is what was there before:

* Before, the systemd service ran as `root`, so the nginx master process ran as root, and then the worker processes ran as an unprivileged user (`user nginx nginx` [here](https://github.com/NixOS/nixpkgs/pull/56255/files#diff-795fa65a7c41a479084de826e4e2e65cL50), or `nobody` by default if thta line is not given).
* Now the systemd service runs as `nginx`, including the master process.

> Could both of you open issues with example configurations?

Yes. Done in #84391.
