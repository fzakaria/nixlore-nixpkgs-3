From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the release documentation
Date: Thu, 16 Apr 2020 12:15:10 +0000
Message-ID: <85369.rc409507927@nixpkgs.nixlore.dev>
In-Reply-To: <85369.rc409505585@nixpkgs.nixlore.dev>
References: <85369@nixpkgs.nixlore.dev> <85369.rc409505585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85369#discussion_r409507927
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -1145,9 +1145,12 @@ systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
>       As well as this, the options <literal>security.acme.acceptTerms</literal> and either
>       <literal>security.acme.email</literal> or <literal>security.acme.certs.&lt;name&gt;.email</literal>
>       must be set in order to use the ACME module.
> -     Certificates will be regenerated anew on the next renewal date. The credentials for simp-le are
> -     preserved and thus it is possible to roll back to previous versions without breaking certificate
> -     generation.
> +     Certificates will be regenerated on activation, no account or certificate will be migrated from simp-le.

Ah yes, if that’s what you mean for "rollback". However:
- a new account will be recreated by lego anwyay, he won’t be able to use the one created by simp_le
- lego will generate new certificates when switching from simp-le to lego the first time, because it doesn’t use the content of /var/lib/acme/your_cert to make its decision. Switching back I don’t know (that will depend on how simp-le computes if a certificate is too old)
