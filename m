From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Sat, 09 May 2020 15:43:26 +0000
Message-ID: <85855.c626194765@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-626194765
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also; we set `LD_LIBRARY_PATH` on `dbus.service` to load nssModules. Why is this needed?

It seems we do, but we shouldn't do that. If we try to not restart `dbus.service`, changes in there don't get propagated. It should just use nscd like everything else.

@arianvp can you file a PR removing this?
