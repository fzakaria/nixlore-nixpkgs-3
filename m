From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Wed, 25 Dec 2019 10:21:58 +0000
Message-ID: <73223.rc361294950@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc361200421@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc361200421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r361294950
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -133,14 +128,16 @@ let
> [...]
> -          group = poolOpts.group;
> +        settings = mapAttrs (name: mkDefault) {
> +          "listen" = poolOpts.socket;
> +          "listen.owner" = poolOpts.user;
> +          "listen.group" = poolOpts.group;
> +          "listen.mode" = "0660";
> +          "user" = poolOpts.user;
> +          "group" = poolOpts.group;

Options `user` and `group` writed to phpfpm configuration:
`cat /nix/store/...-phpfpm-test-01.conf`
```
[global]
daemonize = no
error_log = syslog
rlimit_core = unlimited
rlimit_files = 131072


[test-01]
group = nginx
listen = /run/phpfpm-test-01/test-01.sock
listen.group = nginx
listen.mode = 0660
listen.owner = nginx
pm = dynamic
pm.max_children = 20
pm.max_requests = 400
pm.max_spare_servers = 12
pm.min_spare_servers = 2
pm.start_servers = 4
user = nginx
```
