From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sat, 23 May 2020 21:35:03 +0000
Message-ID: <76542.rc429580007@nixpkgs.nixlore.dev>
In-Reply-To: <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.patch.993baa587c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429580007
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -400,6 +400,17 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +     <para>
> +       The FQDN is now added (in addition to the hostname) to
> +       <literal>/etc/hosts</literal>. This fixes the FQDN detection (e.g.
> +       <literal>hostname --fqdn</literal>) which is required by some
> +       applications. These new entries take precedence over entries from the
> +       DNS which could cause regressions in some very specific setups.
> +       The old behaviour can e.g. be restored by using
> +       <literal>networking.hosts = lib.mkForce { "127.0.1.1" = [ config.networking.hostName ]; };</literal>.

We should also add the IPv6 entry - it's also present in the default installation.
