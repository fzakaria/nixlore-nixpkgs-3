From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:26:53 +0000
Message-ID: <84122.rc405206187@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405206187
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
> @@ -4,7 +4,12 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = with perlPackages; [
> -    makeWrapper perl GetoptLongDescriptive CPANPLUS Readonly LogLog4perl
> +    makeWrapper
> +    perl
> +    GetoptLongDescriptive
> +    CPANPLUS
> +    Readonly
> +    LogLog4perl

Should we expand all element even if the developer make it inline?
