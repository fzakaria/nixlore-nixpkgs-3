From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 19:30:53 +0000
Message-ID: <76542.rc430055134@nixpkgs.nixlore.dev>
In-Reply-To: <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r430055134
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -415,6 +415,32 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +       The old behaviour can e.g. be restored by using
> +       <literal>networking.hosts = lib.mkForce { "127.0.1.1" = [ config.networking.hostName ]; };</literal>.
> +     </para>
> +   </listitem>
> +   <listitem>
> +     <para>
> +       The hostname (<literal>networking.hostName</literal>) must now be a valid
> +       DNS label (see RFC 1035) and as such must not contain the domain part.

It's great that we check this now. It would have saved me lots of debugging in my mail setup! :heart:
