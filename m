From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Wed, 11 Dec 2019 13:48:36 +0000
Message-ID: <75103.c564549077@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-564549077
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SocketMode` only applies to file-based sockets, see `systemd.socket`:

>       SocketMode=
>           If listening on a file system socket or FIFO, this option specifies the file system access mode used when creating the file node. Takes an access mode in octal
>           notation. Defaults to 0666.

I assume you want to bind to a port, so this shouldn't matter. You might need `CAP_NET_BIND_SERVICE` [to bind on a lower port](https://serverfault.com/questions/916807/net-bind-capability-with-systemd), though.
