From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra: reorganize packages and improvements - call for further help
Date: Tue, 15 Mar 2016 23:19:15 +0000
Message-ID: <13940.c197065789@nixpkgs.nixlore.dev>
In-Reply-To: <13940@nixpkgs.nixlore.dev>
References: <13940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13940#issuecomment-197065789
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cassandra needs a data/data directory to store data. Currently it points to the install directory in /nix/store/... which is read-only and therefore we cannot even start cassandra successfully (see error at the top). What is the best place to point cassandra to? Are there any things to consider given that we might want to support use of different cassandra versions from nix-shell?

I wouldn't default it to anything, if you can avoid it, but see next point.

> cassandra does it's configuration inside the conf/ folder, which contains files like cassandra.yaml and logback.xml which users have to be able to adjust to their liking. Where do we put those? Again under the aspect that we might want to have multiple versions in use with nix-shell.

Is it possible to tell it where to look for cassandra.yaml on the command line or with java/environment variables? The way I'd usually expect this sort of thing to work:
1. Basic nixpkgs package doesn't default to much (or if it does, defaults to storing state in /var and looking for config in /etc, but I'd avoid that if I could)
2. NixOS service module depends on nixpkgs package and constructs appropriately structured cassandra.yaml (and any other config) on the fly when building the system configuration
3. The NixOS module creates a systemd service that starts the cassandra executable, passing it the custom-built configuration

If need be, you can also have the module populate files in /etc for you, but I consider that less elegant (since it relies on what's effectively a global variable being mutated carefully) than just passing in the desired configuration at startup.
