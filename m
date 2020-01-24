From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Fri, 24 Jan 2020 01:17:58 +0000
Message-ID: <78311.rc370436010@nixpkgs.nixlore.dev>
In-Reply-To: <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
References: <78311@nixpkgs.nixlore.dev> <78311.patch.6e83d1687eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311#discussion_r370436010
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux/default.nix b/pkgs/tools/security/enum4linux/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, samba, perl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "enum4linux";
> +  version = "0.8.9";
> +  src = fetchurl {
> +    url = https://labs.portcullis.co.uk/download/enum4linux-0.8.9.tar.gz;

```suggestion
    url = https://labs.portcullis.co.uk/download/enum4linux-${version}.tar.gz;
```
