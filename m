From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add a test for config.users.mutableUsers.
Date: Sun, 19 Nov 2017 18:04:21 +0000
Message-ID: <31569.rc151872337@nixpkgs.nixlore.dev>
In-Reply-To: <31569.patch.1dd0379ba8a8@nixpkgs.nixlore.dev>
References: <31569@nixpkgs.nixlore.dev> <31569.patch.1dd0379ba8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31569#discussion_r151872337
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mutable-users.nix b/nixos/tests/mutable-users.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mutableSystem = nodes.mutable.config.system.build.toplevel;
> +  in ''
> +    $machine->start();
> +    $machine->waitForUnit("default.target");
> +
> +    # Machine starts in immutable mode. Add a user and test if reactivating
> +    # configuration removes the user.
> +    $machine->fail("cat /etc/passwd | grep foobar");

Might want to make that `grep ^foobar:` instead
