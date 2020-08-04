From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Tue, 04 Aug 2020 02:42:40 +0000
Message-ID: <83770.c668347540@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-668347540
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine that if `services.postgresql.enable = true;` this enables a service. That service should then override any config. Putting `pkgs.postgresql` into your package set should just put it in the package set, it does no configuration, it just provides useful defaults.

The main idea is that the package itself should just work without OS manipulation.

What if the user is not a root user? What if they want to play with postgresql and you cannot control `/run/postgresql` nor change its permissions?

The package can and should still work without root level permissions and the ability to manipulate permissions.

`psql` should default onto something that non-root users can make use of.
