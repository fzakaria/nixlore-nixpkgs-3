From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Mon, 11 Mar 2019 09:37:39 +0000
Message-ID: <56922.c471468031@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-471468031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, sounds good (with my limited knowledge).  Dir permissions sound OK as well, according to `man systemd.exec`, but we'd better also check it "in real life" :-)
> If DynamicUser= is used in conjunction with StateDirectory=, CacheDirectory= and LogsDirectory=
           is slightly altered: the directories are created below /var/lib/private, /var/cache/private and
           /var/log/private, respectively, which are host directories made **inaccessible to unprivileged
           users**, which ensures that access to these directories cannot be gained through dynamic user ID
           recycling.
