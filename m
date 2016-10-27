From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Thu, 27 Oct 2016 18:21:12 +0000
Message-ID: <1988.c256727645@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-256727645
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I don't have it in beautiful form which I could just paste, but I can put more details into it. I'm not sure about nginx, but haproxy for example gives you live reload.

so you create a service haproxy like that:
https://github.com/horms/haproxy/blob/master/contrib/systemd/haproxy.service.in
which depends on (but not fails when it fails) a configuration file /var/lib/haproxy.cfg

configuration.service which keeps your nix config, and during the start it links your "current" configuration to /var/lib/haproxy.cfg and does "systemctl reload haproxy" (and you can handle rollback here as well)
