From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 12:12:23 +0000
Message-ID: <82137.rc389621386@nixpkgs.nixlore.dev>
In-Reply-To: <82137.rc389604547@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.rc389604547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389621386
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +      };
> +      httpd.inheritChannel = "true";
> +      # TODO(edef): support SSH properly
> +      sshd.listenAddress = "off";
> +      cache.directory = "/var/cache/gerrit";
> +    };
> +
> +    users.users.gerrit = {};

Maybe! I wasn't sure how that would interact with some parts of my target environment, so I haven't tried it yet.
