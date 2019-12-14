From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 18:14:00 +0000
Message-ID: <75620.rc357930878@nixpkgs.nixlore.dev>
In-Reply-To: <75620@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357930878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs =[pkgconfig apacheHttpd openssl openldap];
> +
> +  configureFlags =[
> +       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
> +    ];
> +
> +  installFlags =[
> +           "INCLUDEDIR=$(out)/include"

```suggestion
           "INCLUDEDIR=${placeholder ''out''}/include"
```

is preferred these days, since the value will be directly substituted by Nix. `$(out)` relies on `make` substituting it and it might be confusing with regards to escaping.
