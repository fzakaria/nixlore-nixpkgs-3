From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Mon, 14 Mar 2022 11:06:15 +0000
Message-ID: <34638.c1066650142@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-1066650142
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue should be closed. The original issue is the hardcoded call to `/sbin/request-key` which has been fixed in PR https://github.com/NixOS/nixpkgs/pull/73989 in Dec 2019. Kerberos CIFS mounts work just fine when simply adding `/etc/request-key.conf` like in this comment by @Shados: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-524688091. However, adding `/etc/request-key.conf` to the `keyutils` package would be good in my opinion, so perhaps that should become the main point of this issue, or a new issue could be created.
