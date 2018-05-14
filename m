From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Mon, 14 May 2018 23:05:30 +0000
Message-ID: <40522.rc188124328@nixpkgs.nixlore.dev>
In-Reply-To: <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev> <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#discussion_r188124328
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nexus.nix b/nixos/tests/nexus.nix
> @@ -6,29 +6,27 @@
> [...]
>      startAll;
>  
>      $server->waitForUnit("nexus");
> -
> -    print $server->execute("sudo -u nexus groups");
> -    $server->mustSucceed("sudo -u nexus groups | grep nexus | grep users");
> -
>      $server->waitForOpenPort(8081);

This takes quite long on my local machine because the service starts up slowly. May time out on Hydra. But let's see before we make this more complicated.
