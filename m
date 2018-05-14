From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos cups: support for socket activation [WIP]
Date: Mon, 14 May 2018 19:00:06 +0000
Message-ID: <40491.rc188062370@nixpkgs.nixlore.dev>
In-Reply-To: <40491.patch.ec9135d87d69@nixpkgs.nixlore.dev>
References: <40491@nixpkgs.nixlore.dev> <40491.patch.ec9135d87d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40491#discussion_r188062370
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
> @@ -35,12 +35,11 @@ import ./make-test.nix ({pkgs, ... }: {
>        startAll;
>  
>        # Make sure that cups is up on both sides.
> -      $server->waitForUnit("cups.service");
> -      $client->waitForUnit("cups.service");
> -      $client->sleep(10); # wait until cups is fully initialized
> +      $server->waitForUnit("sockets.target");

Shouldn't both configurations (socket activated and not socket activated) be tested? (I can see the old test was not reliable and your test is better.)
