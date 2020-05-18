From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: more 20.03 release notes updates
Date: Mon, 18 May 2020 09:45:19 +0000
Message-ID: <87911.rc426501292@nixpkgs.nixlore.dev>
In-Reply-To: <87911.patch.50361cce6399@nixpkgs.nixlore.dev>
References: <87911@nixpkgs.nixlore.dev> <87911.patch.50361cce6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87911#discussion_r426501292
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -1145,11 +1145,29 @@ systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
> [...]
> +        thus it is possible to roll back to previous versions without breaking certificate generation.
> +        Note also that in contrary to simp-le a new private key is recreated at each renewal by default, which can
> +        have consequences if you embed your public key in apps.
> +       </para>
> +       <para>
> +        A separate Let's-Encyrpt-account is registered for each distinctive
> +        <literal>security.acme.email</literal>/<literal>security.acme.certs.&lt;name&gt;.email</literal>.
> +        If you have several certificates, this may trigger Let's-Encrypt account rate limits during the update

ACME here, too.
