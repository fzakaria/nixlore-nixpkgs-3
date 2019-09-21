From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:45:10 +0000
Message-ID: <68604.rc326855862@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326790894@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326790894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855862
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +      ];
> +
> +    systemd.services.ttyd = {
> +      description = "ttyd Web Server Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "sshd.service" ];
> +      after = [ "sshd.service" ];

Good catch, not really. Thanks!.
I based this of of `shellinabox` so it just stayed there.

[1] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/shellinabox.nix
