From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: containers interfaces should be blacklisted
Date: Thu, 03 Sep 2015 08:00:56 +0000
Message-ID: <9628.c137371528@nixpkgs.nixlore.dev>
In-Reply-To: <9628@nixpkgs.nixlore.dev>
References: <9628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9628#issuecomment-137371528
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/connman/main.conf` is ignored because connman is built with `sysconfdir` flag set to  `${out}/etc`.
[related code](https://github.com/NixOS/nixpkgs/blob/b653aac1ccf40acee51fc6240b63c12f17e23a1a/pkgs/tools/networking/connman/default.nix#L27)

`$out/etc` being read only, it is currently impossible for users to add extra configuration.

I see 2 options here:
1. set `sysconfdir` to `/etc/` so user can add custom configuration
2. generate a default `$out/etc/connman/main.conf` with blacklist rules for containers and an extra option like `networking.connman.extraConfig` for user extra config.

Option 2. seems the nix way to do it but I would like to have some feedback before trying to implement it.

Also, what would be a good aproach in case user want to blacklist other interfaces?
Is adding another setting like `networking.connman.interfaceBlacklist` with a default value of `vmnet,vboxnet,virbr,ifb,ve` acceptable?
