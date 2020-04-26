From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Sun, 26 Apr 2020 09:26:58 +0000
Message-ID: <85875.c619516959@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-619516959
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `/data2` exist? If not, try creating it and see if that fixes the issue.

Otherwise, maybe have a look at `systemctl status data2.mount` and `journalctl -eu data2.mount` to see if there are any relevant errors.
