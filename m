From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 20 Apr 2020 15:31:31 +0000
Message-ID: <85567.rc411474544@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r411474544
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -212,7 +212,20 @@ environment.systemPackages = [
> [...]
> +     <para>
> +       Now nginx web server started in sandbox mode. By default, recording is
> +       allowed in <literal>/var/spool/nginx</literal>. To allow writing to other folders,
> +       use <literal>systemd.services.nginx.serviceConfig.ReadWritePaths</literal>
> +       <programlisting>
> +systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> +       </programlisting>
> +       Breaks the nginx lua and pagespeed modules. To correct work need disable <literal>MemoryDenyWriteExecute</literal>

Can we test if these modules are enabled, and only enable `MemoryDenyWriteExecute` when they're not enabled?
