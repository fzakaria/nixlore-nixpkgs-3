From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solr trys to create own log-folder in the store
Date: Mon, 09 Mar 2020 01:27:33 +0000
Message-ID: <81732.c596280457@nixpkgs.nixlore.dev>
In-Reply-To: <81732@nixpkgs.nixlore.dev>
References: <81732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81732#issuecomment-596280457
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mirroregg123 a key concept to nixos that you might have overlooked is that we split packages from services, where most other gnu/linux distros don't separate the two concepts. If you want to run a `solr` server on nixos you shouldn't install the package, instead you should enable the service (via `services.solr.enable`, as you found out). Generally our services are managed by `systemd` so you can do things like `systemctl stop solr.service` and `systemctl start solr.service`, if you need to.

I put together a quick hack to expose the required environment variables to `solr` in [this](https://github.com/aanderse/nixpkgs/tree/solr) branch, but I'm not convinced it is a great solution... nor have I really tested it.

Does the explanation of services being separate from packages make the situation any clearer?
