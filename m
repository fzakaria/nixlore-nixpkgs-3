From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 11:18:36 +0000
Message-ID: <11897.c166865694@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897#issuecomment-166865694
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: Yes, we have some use of listenAddress in other modules:

```
$ git grep -l "listenAddress" nixos/modules
nixos/modules/services/amqp/rabbitmq.nix
nixos/modules/services/databases/4store-endpoint.nix
nixos/modules/services/databases/virtuoso.nix
nixos/modules/services/monitoring/bosun.nix
nixos/modules/services/networking/git-daemon.nix
nixos/modules/services/networking/notbit.nix
nixos/modules/services/networking/privoxy.nix
nixos/modules/services/networking/ssh/sshd.nix
nixos/modules/services/printing/cupsd.nix
nixos/modules/services/security/hologram.nix
```

There are many more `host` options than `listenAddress` in nixos, but I think host is mostly used for "the address a client should connect to". (I didn't manually check all options.)
