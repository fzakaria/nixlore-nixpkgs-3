From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Mon, 09 Jan 2017 05:38:04 +0000
Message-ID: <21320.rc95104057@nixpkgs.nixlore.dev>
In-Reply-To: <21320.rc93551611@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev> <21320.rc93551611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#discussion_r95104057
X-GitHub-Login: fpletz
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

I'm not to happy about that sentence because it seems to happen only under certain circumstances but let's keep it there and remove it when  #20947 is fixed. I've set the milestone to 17.03.

We will probably also have to move away from simp_le soon because it's not maintained anymore and needs patches to work properly.
