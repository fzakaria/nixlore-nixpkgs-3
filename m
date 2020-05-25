From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: more 20.03 release notes updates
Date: Mon, 25 May 2020 09:07:34 +0000
Message-ID: <87911.rc429823176@nixpkgs.nixlore.dev>
In-Reply-To: <87911.rc426502162@nixpkgs.nixlore.dev>
References: <87911@nixpkgs.nixlore.dev> <87911.rc426502162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87911#discussion_r429823176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -1145,11 +1145,29 @@ systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
> [...]
> +        If you have several certificates, this may trigger Let's-Encrypt account rate limits during the update
> +        (currently max. 10 accounts each 3h). To prevent this, you can use the same email-address for all your
> +        certificates.
> +       </para>
> +      </listitem>
> +      <listitem><para>By default, now "ec384"-certificates are created instead of rsa-certificates.
> +        You may want to change this by setting <literal>security.acme.certs.&lt;name&gt;.keyType</literal>
> +        back to e.g. <literal>rsa4096</literal>, especially if you are using the certificate for a mailserver.

We backported the change to use `ec256` to 20.03 as well, as that's what `lego` will default to in their next version: https://github.com/go-acme/lego/issues/1091
