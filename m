From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Mon, 14 May 2018 23:13:14 +0000
Message-ID: <40522.rc188125591@nixpkgs.nixlore.dev>
In-Reply-To: <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev> <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#discussion_r188125591
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nexus.nix b/nixos/tests/nexus.nix
> @@ -6,29 +6,27 @@
> [...]
>      $server->waitForUnit("nexus");
> -
> -    print $server->execute("sudo -u nexus groups");
> -    $server->mustSucceed("sudo -u nexus groups | grep nexus | grep users");
> -
>      $server->waitForOpenPort(8081);
> +
> +    $server->succeed("curl 127.0.0.1:8081/nexus");

Please use  `curl --fail` because by default, `curl` will exit with 0 even when the server gives a 404 or 500 ...
I would also add some code to sanity check the html output, like `| grep -q 'Nexus Repository Manager'`.
