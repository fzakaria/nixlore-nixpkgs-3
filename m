From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Tue, 29 Oct 2019 22:55:35 +0000
Message-ID: <68604.rc340364105@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326791436@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326791436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r340364105
X-GitHub-Login: infinisil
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

Oh I see, yeah that sounds fine then. I'd add `User = "root"` and a comment above explaining why it needs root (because it needs to allow login to any user).
