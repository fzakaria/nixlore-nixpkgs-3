From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:52:45 +0000
Message-ID: <57699.rc266200364@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266071187@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266071187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266200364
X-GitHub-Login: Ekleog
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

Looks great this way, thanks! Totally agree we definitely need a style guide; currently the most frequent formattings I see are these, I think (but I'm likely biased by my own personal preferences):
```nix
{
  a = let foo = bar; in baz;
  b =
    let foo = bar;
    in baz;
  c =
    let
      foo = bar;
    in baz;
  d =
    let
      foo = bar;
    in
      baz;
  e =
    let
      foo = bar;
    in
    baz; # mostly used to stay at column 0
}
