From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: fix apply global phpOptions
Date: Tue, 05 Nov 2019 20:20:22 +0000
Message-ID: <72767.c550002393@nixpkgs.nixlore.dev>
In-Reply-To: <72767@nixpkgs.nixlore.dev>
References: <72767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72767#issuecomment-550002393
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code:
```
        settings = mapAttrs (name: mkDefault){
          listen = poolOpts.socket;
          user = poolOpts.user;
          group = poolOpts.group;
```
generates a file in this form
```
[test-01]
group = wwwrun
listen = 9000
listen.allowed_clients = 127.0.0.1, 129.0.0.223, 129.0.0.48
listen.backlog = 65536
listen.group = wwwrun
listen.mode = 0660
listen.owner = wwwrun
pm = dynamic
pm.max_children = 20
pm.max_requests = 400
pm.max_spare_servers = 12
pm.min_spare_servers = 2
pm.start_servers = 4
user = wwwrun
```
How to make lines displayed first:
```
[test-01]
listen = 9000
user = wwwrun
group = wwwrun
listen = 9000
listen.allowed_clients = 127.0.0.1, 129.0.0.223, 129.0.0.48
listen.backlog = 65536
listen.group = wwwrun
listen.mode = 0660
listen.owner = wwwrun
pm = dynamic
pm.max_children = 20
pm.max_requests = 400
pm.max_spare_servers = 12
pm.min_spare_servers = 2
pm.start_servers = 4
```
