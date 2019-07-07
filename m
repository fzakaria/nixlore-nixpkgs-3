From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 00:51:12 +0000
Message-ID: <60436.rc300846163@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r300846163
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tiddlywiki.nix b/nixos/tests/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +    configured = {
> +      boot.postBootCommands = ''
> +        echo "username,password
> +        somelogin,somesecret" > /home/somebody/wikiusers.csv
> +      '';
> +      users.users.somebody = {
> +        home = "/home/somebody";
> +        createHome = true;

Probably should just replace is `isNormalUser = true;` as that will take care of creating the home directory and more.
