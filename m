From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Sun, 05 Apr 2020 10:49:05 +0000
Message-ID: <84136.rc403683865@nixpkgs.nixlore.dev>
In-Reply-To: <84136@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403683865
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
> @@ -0,0 +1,298 @@
> [...]
> +      networking = {
> +        interfaces.eth1 = {
> +          ipv4.addresses = [
> +            { address = "192.168.1.1"; prefixLength = 24; }
> +          ];
> +        };
> +        extraHosts = ''
> +          192.168.1.1 galera_01

If galera_01/02 and galera03/04 never actually talk to each other, maybe make it separate VM tests?
