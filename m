From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sat, 23 May 2020 21:33:57 +0000
Message-ID: <76542.rc429579952@nixpkgs.nixlore.dev>
In-Reply-To: <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429579952
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -400,6 +400,17 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The FQDN is now added (in addition to the hostname) to
> +       <literal>/etc/hosts</literal>. This fixes the FQDN detection (e.g.
> +       <literal>hostname --fqdn</literal>) which is required by some
> +       applications. These new entries take precedence over entries from the

rl-2009 is pretty generic. Probably it might make sense to explain a bit more what you're talking about:

> In addition to the hostname, the full qualified domain name (FQDN), which consists of "${cfg.hostName}" and "${cfg.domain}" is now added to /etc/hosts, to fix the `hostname --fqdn` command and other applications that try to determine the FQDN. These new entries…

I was too lazy to add the docbook tags ;-)
