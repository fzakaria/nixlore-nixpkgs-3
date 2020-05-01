From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 17:06:51 +0000
Message-ID: <86347.rc418636242@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc417890802@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc417890802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418636242
X-GitHub-Login: m1cr0man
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

Yeah link renders nothing on its own whereas xref puts in the option path. Although, I noticed the close tag was in the wrong place, fixed now.
