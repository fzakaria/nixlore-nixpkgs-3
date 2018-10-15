From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Mon, 15 Oct 2018 14:58:45 +0000
Message-ID: <19703.c429888156@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-429888156
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: The now-merged module was introduced in #47159.

While @jluttine 's code was well-written, the task of ripping out all the modularization for multiple instances, different databases and different web servers was still too large to be handled in a reasonable time, so I settled with doing a simple, stateful nextcloud installation for 18.03 back then.

@jluttine I think the main problem with your code was that you essentially developed a full-blown universal web service definition like proposed in #22067, but intermingled with the concrete nextcloud module. As there was no progress on the universal web service definition side, your code is probably the most advanced prototype for this, and removing the nextcloud-specific parts to get to something reusable to write other web services indepentently of database and webserver might be a worthy endeavour.
