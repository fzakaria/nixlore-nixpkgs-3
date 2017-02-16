From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft_gsl: init at 2017-02-13
Date: Thu, 16 Feb 2017 11:51:19 +0000
Message-ID: <22852.rc101501400@nixpkgs.nixlore.dev>
In-Reply-To: <22852.patch.3bb98dfc9f04@nixpkgs.nixlore.dev>
References: <22852@nixpkgs.nixlore.dev> <22852.patch.3bb98dfc9f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22852#discussion_r101501400
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "microsoft_gsl-${version}";
> +  version = "2017-02-13";
> +
> +  src = fetchgit {
> +    url = "https://github.com/Microsoft/GSL.git";
> +    rev = "3819df6e378ffccf0e29465afe99c3b324c2aa70";
> +    sha256 = "03d17mnx6n175aakin313308q14wzvaa9pd0m1yfk6ckhha4qf35";

This would be better implemented with fetchFromGitHub:

```nix
fetchFromGitHub {
  owner = "Microsoft";
  repo = "GSL";
  rev = "3819df6e378ffccf0e29465afe99c3b324c2aa70";
  sha256 = "..."; # this will be different then the sha you already have
}
```
