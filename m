From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Sun, 15 Sep 2019 11:07:03 +0000
Message-ID: <55973.c531556158@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-531556158
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm back!
@yegortimoshenko I updated this branch to not introduce any new options and I also changed `/host/etc` to `/host-etc` because `/etc/resolv.conf` is symlinked to `../run/` in systemd. Fedora also stores its SSL certificates as a symlink to somewhere not included in the current `etc` package so that should be investigated too.
