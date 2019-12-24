From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 24 Dec 2019 20:54:14 +0000
Message-ID: <56255.c568801340@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-568801340
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit breaks `services.nginx.virtualHosts.<vhost>.useACMEHost`, even with `security.acme.certs.<vhost>.allowKeysForGroup` and group `nginx`. ~~I haven't figured out why, yet.~~

It's because the permissions on the `pem` files that `acme` writes are `-rwx------` and ownership is `root:nginx`

*edit*: I believe this is because I didn't originally have `allowKeysForGroup` set. It was working anyway because `nginx` was reading certs as `root`. Now that it's not, I noticed that `allowKeysForGroup` was not set. I've enabled it, but it appears that the `acme` service only sets permissions to `0750` if `allowKeysForGroup` is set when it renews certs, which mine hasn't done.

tldr; I think this is a configuration issue on my end and it shouldn't affect other users who've set it up properly. I'll confirm later when I've had a chance to check this.

*edit2*: yes, it's as I explained. This was just a configuration error on my end that manifested once the change to the `nginx` module was made. Sorry for the false alarm.
