From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service improvements
Date: Mon, 19 Jan 2015 15:58:55 +0000
Message-ID: <5846.c70516582@nixpkgs.nixlore.dev>
In-Reply-To: <5846@nixpkgs.nixlore.dev>
References: <5846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5846#issuecomment-70516582
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This delay `5s` doesn't generate any friction, but only ensures that the service is started.
If it was anyway started from the first time, then it wasn't delayed at all as it is `RestartSec` parameter `on-failure` only.
So when something is wrong, it will give it `5s` or `10s` before retrying.. and this `something is wrong` might really need `5s` as we know the `dhcpd` problem now https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70471743 ...

with `1s` it will try just 4-5 times (takes only 5 seconds before systemd gaves up) which is not enough
