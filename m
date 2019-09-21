From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:45:17 +0000
Message-ID: <68604.rc326855866@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326791436@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326791436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855866
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +      description = "ttyd Web Server Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "sshd.service" ];
> +      after = [ "sshd.service" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cmd}";

When running `login` it needs to be root.
```
login
login: Cannot possibly work without effective root
```
Not sure how to handle it. Can add the user that run's ttyd to sudo, and then have it execute login using sudo?
