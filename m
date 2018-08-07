From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 18:35:16 +0000
Message-ID: <44556.rc208340319@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208340319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -0,0 +1,125 @@
> [...]
> +    $machine->waitUntilSucceeds('ls /tmp/decl.example.org-ca.pem');
> +    $machine->waitUntilSucceeds('ls /tmp/decl.example.org-key.pem');
> +    $machine->waitUntilSucceeds('ls /tmp/decl.example.org-cert.pem');
> +    $machine->waitUntilSucceeds('ls /tmp/imp.example.org-ca.pem');
> +    $machine->waitUntilSucceeds('ls /tmp/imp.example.org-key.pem');
> +    $machine->waitUntilSucceeds('ls /tmp/imp.example.org-cert.pem');
> +    $machine->waitForUnit('nginx.service');
> +    $machine->succeed('[ "1" -lt "$(journalctl -u nginx | grep "Starting Nginx" | wc -l)" ]');

Why this weird check? Maybe a `$machine->sleep(3)` will work instead if the `waitForUnit` really isn't enough.
