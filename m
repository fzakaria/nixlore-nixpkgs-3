From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: change location configuration file to /etc/nginx/nginx.conf
Date: Thu, 27 Dec 2018 17:14:09 +0000
Message-ID: <52098.c450193761@nixpkgs.nixlore.dev>
In-Reply-To: <52098@nixpkgs.nixlore.dev>
References: <52098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52098#issuecomment-450193761
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer not to do this. The current state allows for users to run these services ad-hoc, without any NixOS system even, with `nix-build '<nixpkgs/nixos>' -A config.systemd.services.nginx.runner`, and I think some people do indeed make use of this with nginx in their nix-shells. This change would make it dependent on a NixOS system and break this very neat functionality.

For easily viewing config files, I prefer to have modules export a `configFile` option, so people can `vim $(nix-build '<nixpkgs/nixos>' -A config.services.foo.configFile` to view it, which has the added side benefit of users being able to supply their own config file.
