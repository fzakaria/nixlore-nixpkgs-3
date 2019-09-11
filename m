From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Wed, 11 Sep 2019 19:32:42 +0000
Message-ID: <68263.rc323420735@nixpkgs.nixlore.dev>
In-Reply-To: <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r323420735
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, jdk, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "micronaut-${version}";
> +  version = "1.2.1";
> +  src = fetchzip {
> +    url = "https://github.com/micronaut-projects/micronaut-core/releases/download/v1.2.1/micronaut-1.2.1.zip";

```suggestion
    url = "https://github.com/micronaut-projects/micronaut-core/releases/download/v${version}/micronaut-${version}.zip";
```
