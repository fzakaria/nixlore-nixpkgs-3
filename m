From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 24 May 2020 17:30:10 +0000
Message-ID: <76542.rc429658080@nixpkgs.nixlore.dev>
In-Reply-To: <76542.rc429580007@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.rc429580007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429658080
X-GitHub-Login: primeos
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

But only for `localhost`, not the hostname (see [L169](https://github.com/NixOS/nixpkgs/pull/76542/files#diff-b5d003cea757b9b78e395c97c620563eL169)). The hostname is only resolved to `127.0.1.1` (if I didn't miss anything).

BTW: Should we resolve the FQDN and hostname to `127.0.1.1` (old implementation) or `127.0.0.1` (current state of this PR)? Using `127.0.1.1` has the advantage that we can resolve it back to the FQDN/hostname but also the huge drawback that it won't work if a service only listens to `127.0.0.1` (which is often the case, e.g. for DBs, CUPS, static site generators, etc. - and one can easily miss the fact that the IP isn't exactly `127.0.0.1`).

Due to the drawbacks / potential issues I'm preferring `127.0.0.1` but I don't have a strong opinion. Also if services listen to `::1` in addition to `127.0.0.1` it should still work if we use `127.0.1.1`.
