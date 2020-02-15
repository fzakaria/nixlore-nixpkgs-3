From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dumpasn1: init at unstable-2014-06-26
Date: Sat, 15 Feb 2020 20:54:28 +0000
Message-ID: <80201.rc379855498@nixpkgs.nixlore.dev>
In-Reply-To: <80201.patch.4270ee336430@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev> <80201.patch.4270ee336430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201#discussion_r379855498
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./a.out $out/bin/dumpasn1
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "object dump program that will dump data encoded using any of the ASN.1 encoding rules in a variety of user-specified formats";

generally description is a concise one-liner. Use longDescription if you want to expand.

Also
```suggestion
      "Object dump program that will dump data encoded using any of the ASN.1 encoding rules in a variety of user-specified formats";
```
