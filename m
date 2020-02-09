From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:17:11 +0000
Message-ID: <77578.rc376795901@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376795901
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -79,15 +108,48 @@ in import ./make-test-python.nix {
> [...]
> +            before = [ "acme-finished-example.com.target" "nginx.service" ];
> +            wantedBy = [ "nginx.service" ];
> +          };
> +          services.nginx.virtualHosts."c.example.com" = {
> +            forceSSL = true;
> +            sslCertificate = config.security.acme.certs."example.com".directory + "/cert.pem";
> +            sslTrustedCertificate = config.security.acme.certs."example.com".directory + "/full.pem";
> +            sslCertificateKey = config.security.acme.certs."example.com".directory + "/key.pem";

This is then probably not necessary anymore, too.
