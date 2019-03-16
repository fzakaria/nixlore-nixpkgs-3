From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:42:24 +0000
Message-ID: <57699.rc266200079@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266071187@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266071187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266200079
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +   For more information, please refer to the
> +   <link xlink:href="https://github.com/matrix-org/synapse#synapse-installation">
> +    installation instructions of Synapse
> +   </link>.
> +   <programlisting>
> +    let
> +      fqdn = let
> +        join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";

You mean like this?

```nix
let
  fqdn =
    let
      join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";
    in join config.networking.hostName config.networking.domain;
in {
…
};
```
Changed to this style now, the other two bindings as well.

I always struggle to format `let` bindings. :/ Any good example would be appreciated, as almost any let binding you find in nixpkgs is formatted differently… Can't wait for an actual style guide.
