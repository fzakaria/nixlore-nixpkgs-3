From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Tue, 14 Apr 2020 13:26:58 +0000
Message-ID: <85223.c613441799@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#issuecomment-613441799
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/13d643cf77d2759d358ac18c10f6595d191dd2ac/nixos/modules/services/web-servers/nginx/default.nix#L693

HEre `ngnix` is ordered `after` the self signed cert, as you'd expect.  (Nginx will fail to start if the self-signed cert is not yet there)

On my server it also shows up as a dependency for nginx, and nginx is ordered `after` the `selfsigned` correctly.


```
[root@arianvp:~]# systemd-analyze dot nginx.service
digraph systemd {
	"multi-user.target"->"nginx.service" [color="green"];
	"multi-user.target"->"nginx.service" [color="grey66"];
	"nginx.service"->"acme-selfsigned-arianvp.me.service" [color="green"];
	"nginx.service"->"acme-selfsigned-arianvp.me.service" [color="grey66"];
	"nginx.service"->"acme-arianvp.me.service" [color="grey66"];
        (...sic..)
}
   Color legend: black     = Requires
                 dark blue = Requisite
                 dark grey = Wants
                 red       = Conflicts
                 green     = After
[root@arianvp:~]# systemctl show nginx -p After
After=acme-selfsigned-arianvp.me.service

```
