From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Thu, 30 Apr 2020 03:53:00 +0000
Message-ID: <80609.c621596968@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-621596968
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimented some more with using `NIX_REDIRECTS` to move the database and config files out of `/var/opt/mssql`. It's doing something that `libredirect.c` doesn't currently support though, and I haven't been able to figure out what that is by fiddling with the wires. [strace logging here](https://gist.github.com/xavierzwirtz/fb886418c74537c0450d0d7dfe24cd9d).
