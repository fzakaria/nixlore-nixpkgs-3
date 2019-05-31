From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add libcoap
Date: Fri, 31 May 2019 19:40:30 +0000
Message-ID: <62320.rc289526541@nixpkgs.nixlore.dev>
In-Reply-To: <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
References: <62320@nixpkgs.nixlore.dev> <62320.patch.14210075f1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62320#discussion_r289526541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/libcoap/default.nix b/pkgs/applications/networking/libcoap/default.nix
> @@ -0,0 +1,31 @@
> +{ fetchFromGitHub, automake, autoconf, which, libtool, stdenv }:
> +stdenv.mkDerivation {
> +  pname = "libcoap";
> +  version = "4.2.0";
> +  src = fetchFromGitHub {
> +    repo = "libcoap";
> +    owner = "obgm";
> +    rev = "v4.2.0";

This will make updates easier:

```suggestion
    rev = "v{version}";
```
