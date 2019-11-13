From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP p11-kit: use meson
Date: Wed, 13 Nov 2019 17:13:58 +0000
Message-ID: <73341.rc345888717@nixpkgs.nixlore.dev>
In-Reply-To: <73341.patch.c66835b42ae3@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev> <73341.patch.c66835b42ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341#discussion_r345888717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -16,17 +16,12 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> -
> -  configureFlags = [
> -    "--sysconfdir=/etc"
> -    "--localstatedir=/var"
> -    "--without-trust-paths"
> +  mesonFlags = [
> +    "-Dsystem_config=${placeholder "out"}/etc"

This should probably be 
```suggestion
    "-Dsystem_config=${placeholder "out"}/etc/pkcs11"
```

https://github.com/p11-glue/p11-kit/blob/ef2716d18e1098effb8f3a90653c6264b2fec426/meson.build#L288-L291
