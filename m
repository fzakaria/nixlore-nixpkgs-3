From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 09:50:52 +0000
Message-ID: <86347.rc417890802@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417890802
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> -
> -    location /.well-known/acme-challenge {
> -      root /var/www/challenges;
> -    }
> +<xref linkend="opt-security.acme.acceptTerms" /> = true;
> +<xref linkend="opt-security.acme.email" /> = "admin+acme@example.com";
> +services.nginx = {
> +  <link linkend="opt-services.nginx.enable">enable = true;</link>

```suggestion
  <link linkend="opt-services.nginx.enable"> = true;</link>
```
or does this render differently?

I'd personally prefer the `<link linkend="…">…</link>` syntax, as used below.
