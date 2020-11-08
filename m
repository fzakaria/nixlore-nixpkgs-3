From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Sun, 08 Nov 2020 19:48:50 +0000
Message-ID: <86347.rc519468836@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r519468836
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -6,92 +6,249 @@
> [...]
> 
> -    location / {
> -      return 301 https://$host$request_uri;
> -    }
> -  }
> +    # We can also add a different vhost and reuse the same certificate
> +    # but we have to append extraDomains manually.
> +    <link linkend="opt-security.acme.certs._name_.extraDomains">security.acme.certs."foo.example.com".extraDomains."baz.example.com"</link> = null;

This should be commented out or moved out of the services.nginx.virtualhost attribute set I think- at the moment it looks like there should be an option services.nginx.virtualhosts.security.acme.certs<name>.extraDomains, which doesn't exist afaic
