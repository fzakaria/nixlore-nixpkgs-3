From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Tue, 13 Feb 2018 13:28:24 +0000
Message-ID: <34265.c365266375@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-365266375
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I don't think I can do this in a clean way for NixOS module.

I’d to it like this:

For the packages:
```
let
  majorVersion = 6;
in … {
  version = "${toString majorVersion}.x.x";
  …
  passthrough = { inherit majorVersion; };
}
```

And then use `cfg.package.majorVersion >= 7` to switch in the module.

> how'd you prefer the new and the old package named in all-packages?

They should probably be named
```
rabbitmq-server = rabbitmq-server_3_6;
rabbitmq-server_3_6 = …
rabbitmq-server_3_7 = …
```

Notice that I changed the (historical) `_` to `-`, that needs to be documented in the release notes under `nixos/doc/manual/release-notes/`.
