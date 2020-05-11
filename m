From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 14:02:42 +0000
Message-ID: <85567.rc423062377@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423062377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -235,7 +235,20 @@ php.override {
> [...]
> +     <para>
> +       Now nginx web server started in sandbox mode. By default, write access to
> +       <literal>services.nginx.stateDir</literal> is allowed. To allow writing to other folders,
> +       use <literal>systemd.services.nginx.serviceConfig.ReadWritePaths</literal>
> +       <programlisting>
> +systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> +       </programlisting>
> +       Breaks the nginx lua and pagespeed modules. To correct work need disable <literal>MemoryDenyWriteExecute</literal>

This line can be dropped now.
