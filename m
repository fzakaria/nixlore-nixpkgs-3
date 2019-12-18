From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Wed, 18 Dec 2019 14:46:57 +0000
Message-ID: <75620.rc359383561@nixpkgs.nixlore.dev>
In-Reply-To: <75620.r334021841@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.r334021841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r359383561
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  #
> +  configureFlags = [
> +    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
> +  ];
> +
> +  installFlags = [
> +    "INCLUDEDIR=${placeholder ''out''}/include"
> +    "LIBEXECDIR=$(out)/modules"

I believe @jtojnar wanted you to replace `$(out)` with `${placeholder ''out''}` here as well.
