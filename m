From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 19:29:16 +0000
Message-ID: <75620.rc357934060@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893308@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357934060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +   sha256 = "1pxapjrzdsk2s25vhgvf56fkakdqcbn9hjncwmqh0asl1pa25iic";
> + };
> +
> + buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
> +
> + configurePlatforms = [];
> + configureFlags = [
> +       "--with-apxs=${apacheHttpd.dev}/bin/apxs"

```suggestion
    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
```
@dirkx this line should only have 4 spaces as it is only 2 levels of indentation in.
