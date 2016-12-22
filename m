From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Thu, 22 Dec 2016 01:18:05 +0000
Message-ID: <21320.rc93551611@nixpkgs.nixlore.dev>
In-Reply-To: <21320.patch.bfdc4c273460@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev> <21320.patch.bfdc4c273460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#discussion_r93551611
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -67,52 +67,30 @@ options for the <literal>security.acme</literal> module.</para>
> [...]
> -  the certificates to actually start. For this reason the ACME module
> -  automatically generates self-signed certificates that will be used by Nginx to
> -  start. After that Nginx is used by ACME to retrieve the actual ACME
> -  certificates. <literal>security.acme.preliminarySelfsigned</literal> can be
> -  used to control whether to generate the self-signed certificates.
> -</para>
> +<para>At the moment you still have to restart Nginx after the ACME
> +certs arrive.</para>

Hrm... we sould put this in the nginx module:

```
    security.acme.certs."hostname" = {
      postRun = "systemctl reload nginx.service";
    };
```
