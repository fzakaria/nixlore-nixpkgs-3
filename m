From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Wed, 19 Oct 2016 05:09:34 +0000
Message-ID: <11908.c254711838@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-254711838
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd version 232 will support dynamically created users for the lifespan of services:

> Support for dynamically creating users for the lifetime of a service
> has been added. If DynamicUser=yes is specified, user and group IDs
> will be allocated from the range 61184..65519 for the lifetime of the
> service. They can be resolved using the new nss-systemd.so NSS
> module. The module must be enabled in /etc/nsswitch.conf. Services
> started in this way have PrivateTmp= and RemoveIPC= enabled, so that
> any resources allocated by the service will be cleaned up when the
> service exits. They also have ProtectHome=read-only and
> ProtectSystem=strict enabled, so they are not able to make any
> permanent modifications to the system.

This sounds to me like it would solve this problem very elegantly.
