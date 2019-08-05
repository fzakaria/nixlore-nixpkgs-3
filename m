From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: user, forwarding and local state dir
Date: Mon, 05 Aug 2019 03:13:39 +0000
Message-ID: <65878.c518070533@nixpkgs.nixlore.dev>
In-Reply-To: <65878@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878#issuecomment-518070533
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Now, port and protocol would make sense to promote to config options as it
>   would allow us to open the firewalls through a toggle as you mention but I
>   don't think that's part of the scope here. We definitely should do it (and
>   add a test!) though.

Actually, just having thought of it a bit more, it's going to be tricky with the port/protocol.

We can run in either server or client mode and the proto/port is specified differently depending on the mode so we need to add a mode as well and act differently based on that. Considering the flexibility/complexity in the configuration file, it might not be worth trying to model that using module options.
