From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sat, 09 Mar 2019 15:51:26 +0000
Message-ID: <57036.rc264004091@nixpkgs.nixlore.dev>
In-Reply-To: <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r264004091
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minidlna.nix b/nixos/tests/minidlna.nix
> @@ -0,0 +1,39 @@
> [...]
> +  testScript =
> +  ''
> +    startAll;
> +
> +    $server->waitForUnit("minidlna");
> +    $server->waitForOpenPort("8200");
> +    $server->succeed("curl --fail http://localhost:8200/");
> +    $client->succeed("curl --fail http://server:8200/");

> I still don't see client being used... ?

This is used here.
