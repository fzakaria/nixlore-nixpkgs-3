From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 24 May 2020 21:46:32 +0000
Message-ID: <76542.rc429678305@nixpkgs.nixlore.dev>
In-Reply-To: <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429678305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -400,6 +400,22 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +   <listitem>
> +     <para>
> +       In addition to the hostname, the fully qualified domain name (FQDN),
> +       which consists of <literal>${cfg.hostName}</literal> and
> +       <literal>${cfg.domain}</literal> is now added to
> +       <literal>/etc/hosts</literal>, to fix the
> +       <literal>hostname --fqdn</literal> command and other applications that
> +       try to determine the FQDN. These new entries take precedence over entries

```suggestion
       <literal>/etc/hosts</literal>, to allow local FQDN resolution, as used by the
       <literal>hostname --fqdn</literal> command and other applications that
       try to determine the FQDN. These new entries take precedence over entries
```
