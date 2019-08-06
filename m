From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 15:08:53 +0000
Message-ID: <65397.rc311117902@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309921415@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309921415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r311117902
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

I'm not sure I understand how that works. Do I define a custom `perlEnv` and then use it instead of `perlPackages.perl` in `buildInputs` and use `patchShebangs` instead of `makeWrapper`? How do I pass the environment to `patchShebangs`? Will `propagatedBuildInputs` be empty? Got an example I can look at?
