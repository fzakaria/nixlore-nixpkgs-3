From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Mon, 10 Aug 2020 17:59:44 +0000
Message-ID: <81432.r464446592@nixpkgs.nixlore.dev>
In-Reply-To: <81432@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#pullrequestreview-464446592
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very cool, thanks for your work. This should finally make it easier to customise the service to allow much more complicated scenarios (without replacing the module).

Some random thoughts: Maybe it makes sense to add a test which uses the new `mysql.target` to not only ensure that ordering works correctly but also to have a working example on how to write those services. Additionally, maybe it makes sense to initialise each database in its own unit - that way you could order your services after eg. `mysql-init-mydatabase.service`.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
