From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:47:43 +0000
Message-ID: <77578.rc376797964@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376797964
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -61,14 +93,11 @@ in import ./make-test-python.nix {
> [...]
>            systemd.targets."acme-finished-b.example.com" = {};
>            systemd.services."acme-b.example.com" = {
>              wants = [ "acme-finished-b.example.com.target" ];
>              before = [ "acme-finished-b.example.com.target" ];
> +            after = [ "nginx.service" ];
>            };
>            services.nginx.virtualHosts."b.example.com" = {
>              enableACME = true;

we should name these "subdomain certs" a bit more self-explaining, like "webroot-nginx" maybe?
