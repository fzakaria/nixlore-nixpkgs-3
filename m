From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Mon, 18 Nov 2019 23:08:38 +0000
Message-ID: <72365.c555252479@nixpkgs.nixlore.dev>
In-Reply-To: <72365@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#issuecomment-555252479
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, it's not really `ensureDatabases` anymore if it's fully declarative, at least not with my original intention of the prefix, and it doesn't fit to e.g. the `config.users.users` option then. Hadn't have the case yet, as I did not come up with a declarative implementation that would make sense to me yet. With the databases, I [intentionally refrained from deleting user data without manual intervention under any circumstance](https://github.com/NixOS/nixpkgs/pull/55510), but as an option you have to explicitly opt in to the possibility, I guess it would be fine. Personally, I don't drop databases often enough for that I can't afford the manual intervention. Being fully declarative at the owner and extensions module is much less destructive, and definitely a good addition, as people probably seldomly modify those manually.
