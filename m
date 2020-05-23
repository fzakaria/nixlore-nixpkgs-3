From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Sat, 23 May 2020 17:19:25 +0000
Message-ID: <49528.c633099337@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-633099337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of this effort would also be to fix our restart behaviour of systemd's `.socket` units, which [also helps keeping connections open during a service restart](http://0pointer.de/blog/projects/socket-activation.html):

> If a service is upgraded we can restart the service while keeping around its sockets, thus ensuring the service is continously responsive. Not a single connection is lost during the upgrade.
 
This requires some coorperation of the managed service, but is also something we should make use of, as it allows us to `systemctl restart` services without the user really noticing ;-)
