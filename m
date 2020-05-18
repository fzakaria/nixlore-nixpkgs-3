From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: more 20.03 release notes updates
Date: Mon, 18 May 2020 12:42:09 +0000
Message-ID: <87911.rc426596078@nixpkgs.nixlore.dev>
In-Reply-To: <87911.rc426502162@nixpkgs.nixlore.dev>
References: <87911@nixpkgs.nixlore.dev> <87911.rc426502162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87911#discussion_r426596078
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

Thanks to the explanation! We should add a small part of it to the `security.acme.certs.<name>.keyType` option, WDYT?
