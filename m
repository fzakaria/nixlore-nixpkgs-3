From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:26:45 +0000
Message-ID: <77578.rc376796584@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc376795888@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc376795888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376796584
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -79,15 +108,48 @@ in import ./make-test-python.nix {
> [...]
> +          systemd.targets."acme-finished-example.com" = {};
> +          systemd.services."acme-example.com" = {
> +            wants = [ "acme-finished-example.com.target" ];
> +            before = [ "acme-finished-example.com.target" "nginx.service" ];
> +            wantedBy = [ "nginx.service" ];
> +          };
> +          services.nginx.virtualHosts."c.example.com" = {
> +            forceSSL = true;

I'm testing wildcard certs. I don't want a cert for c.example.com
