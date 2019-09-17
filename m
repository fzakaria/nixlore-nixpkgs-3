From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab module unsafe path transition after upgrade to 19.09
Date: Tue, 17 Sep 2019 19:19:01 +0000
Message-ID: <68972.c532363216@nixpkgs.nixlore.dev>
In-Reply-To: <68972@nixpkgs.nixlore.dev>
References: <68972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68972#issuecomment-532363216
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the issue is that `/var/www` is owned by `nginx` and `/var/www/gitlab` is owned by `gitlab` which is not allowed by systemd-tmpfiles - a parent directory must be owned by either root or the same user. This could of course be a bug - it's not really obvious to me why this restriction was put in place.
