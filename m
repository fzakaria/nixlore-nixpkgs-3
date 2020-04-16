From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the release documentation
Date: Thu, 16 Apr 2020 12:17:22 +0000
Message-ID: <85369.rc409509253@nixpkgs.nixlore.dev>
In-Reply-To: <85369.rc409505585@nixpkgs.nixlore.dev>
References: <85369@nixpkgs.nixlore.dev> <85369.rc409505585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85369#discussion_r409509253
X-GitHub-Login: arianvp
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

We mean rollback in the sense of  `nixos-rebuild switch --rollback`.  i.e.  the switch to `lego` doesn't destroy any `simp_le` state so if something goes bad with upgrade, you can go back to `19.09` and figure out what went wrong
