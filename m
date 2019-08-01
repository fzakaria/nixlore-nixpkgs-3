From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 22:28:31 +0000
Message-ID: <65397.rc309921415@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309921415
X-GitHub-Login: aanderse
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

Wow! Are all of these direct dependencies of every program? This could probably benefit from using `perl.withPackages` like so:
```
prog1Env = perl.withPackages (p: with p; [ ArchiveZip CGI DateTime ... ]);
prog2Env = perl.withPackages (p: with p; [ DBI FGCI ]);
```

Note you can explicitly list dependencies for each program and a 'better' perl environment will be built. From there you can pass `prog1Env` and `prog2Env` into `buildInputs` and `patchShebangs` can take care of the `perl` binary.
