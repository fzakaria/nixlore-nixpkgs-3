From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Thu, 19 May 2016 10:18:35 +0000
Message-ID: <1988.c220284420@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-220284420
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this 'problem' as well with nginx. A wrong nginx configuration will result in the server stopping.

The current nginx service uses a direct path to the configuration file (which resides in `/nix/store`). Reloading in this case wouldn't do much good as the file will never change.

However, if we were to symlink `/etc/nginx/nginx.conf` to the right configuration file we could check in the `activationScript` if the symlink itself has changed. A bit of a dirty way to do this would be to have the `activationScript` look for `/etc/nginx/nginx.conf` and `/etc/nginx/nginx.previous.conf`. If they are both the same, do nothing. If they are different, reload and update `/etc/nginx/nginx.previous.conf`. There are probably cleaner ways to do this, but I can't think of any at the moment.

Socket activation is another alternative, but it seems like a workaround for what we really want (reloading instead of connection-forwarding).
