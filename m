From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: expose control socket
Date: Sat, 16 Sep 2017 15:20:22 +0000
Message-ID: <28938.c329974825@nixpkgs.nixlore.dev>
In-Reply-To: <28938@nixpkgs.nixlore.dev>
References: <28938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28938#issuecomment-329974825
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jaka Hudoklin <notifications@github.com> writes:

> I mean one way would be `controlSocket.enable` and `controlSocket.path` options, as user would else need to know that `/var/run/tor/control` is where socket should be.

To be honest, I would just remove the `path` option. Too much work to
make it configurable with sandboxing. Just `controlSocket.enable` is
fine.
