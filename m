From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Sat, 26 May 2018 14:31:10 +0000
Message-ID: <40611.rc191050386@nixpkgs.nixlore.dev>
In-Reply-To: <40611.patch.4b5e23deff87@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev> <40611.patch.4b5e23deff87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#discussion_r191050386
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/urn/default.nix b/pkgs/development/compilers/urn/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "urn-${optionalString (extraLibraries != []) "with-libraries-"}${version}";
> +  version = urnVersion;
> +
> +  src = fetchFromGitLab {
> +    owner = "urn";
> +    repo = "urn";
> +    rev = "381208dcaa651569d1de689384364775fa039c1c";

Can you use `rev = "v${version}"` instead? This makes it easier to update the package automatically.
