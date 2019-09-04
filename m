From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 01:01:47 +0000
Message-ID: <65397.rc320535834@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309921415@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309921415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r320535834
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    "--with-confdir=${dataDir}/etc"
> +    "--sysconfdir=${dataDir}/etc"
> +    "--with-spooldir=${dataDir}/spool"
> +    "--with-expldir=${dataDir}/list_data"
> +  ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ perlPackages.perl makeWrapper ];
> +  propagatedBuildInputs = with perlPackages; [

Modified the package to use `perl.withPackages`, please take a look if this is what you meant.
