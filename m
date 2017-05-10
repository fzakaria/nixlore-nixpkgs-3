From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Wed, 10 May 2017 14:01:16 +0000
Message-ID: <25182.c300491146@nixpkgs.nixlore.dev>
In-Reply-To: <25182@nixpkgs.nixlore.dev>
References: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182#issuecomment-300491146
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that would fix it. But I'm wondering if it would be cleaner to just add a `/.well-known/acme-challenge` location to each http server block (port 80) with it's own root/webroot. There is only one service (a http server) needed to help simp_le fulfill the http-01 challenge. Thus IMHO unix permissions should be enough to model the permissions for the directory. It's basically just using or creating a group. In our case we would use the nginx group and set the directory mode to 710. We would need a new option to set the group for the challenges directory or maybe just use the already provided group if we assume that the http server user would also be in that group (i.e. because it also serves a https vhost).

Sidenote: Now I remember why we implemented it this way. We wrote the nginx acme integration before we had the automatic selfsigned cert creation, so we had to get the certs before restarting nginx. That's why we used the same acme-challenge directory and a default vhost so that challenge requests to new vhosts would hit it.
