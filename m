From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Mon, 04 May 2020 20:31:26 +0000
Message-ID: <86600.c623689395@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-623689395
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's quite some distros (RHEL, CentOS, Ubuntu, …) that also [remove contents in `/tmp` regularily](https://serverfault.com/questions/377348/when-does-tmp-get-cleared/377349), not just on boot, so I wouldn't consider occasional cleaning up of `/tmp` that unusual.

I didn't check how these scripts would behave in your `/tmp/ourservice/ourprogram-temp` scenario, but if you create multiple files a directory structure, and these stay around for longer than 10 days, I wouldn't consider them temporary, but "state", or "runtime files" (so they'd belong to `/var/lib/$myservice`, or `/run/$myservice` IMHO) ;-)

We might want to make `q` overridable with `q!` upstream, or if that doesn't fly, document how to override the systemd-provided tmpfiles.
