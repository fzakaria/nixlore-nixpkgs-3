From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 12:00:00 +0000
Message-ID: <75435.rc426252983@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426252983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,50 @@
> [...]
> +, python37Packages
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "fprintd" + stdenv.lib.optionalString thinkpad "-thinkpad";
> -  version = "0.9.0";
> +  pname = "fprintd";
> +  version = "1.90.1";

gtk-doc will not be persisted without devdoc output:

```suggestion

  outputs = [ "out" "devdoc" ];

```
