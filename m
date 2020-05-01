From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 17:08:02 +0000
Message-ID: <86347.rc418636749@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc417894991@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc417894991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418636749
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +   Using ACME certificates with Apache virtual hosts is identical
> +   to using them with Nginx. The attribute names are all the same, just replace
> +   "nginx" with "httpd" where appropriate.
>    </para>
>   </section>
>   <section xml:id="module-security-acme-configuring">
> -  <title>Configuring</title>
> +  <title>Manual configuration of HTTP-01 validation</title>

I feel it's good to keep this for 2 reasons, one is so people know how to integrate it with existing setups where maybe they do want to use port 80 for things and have a vhost there, and secondly explaining how the system works so that it can be adapted for other web servers is important.
