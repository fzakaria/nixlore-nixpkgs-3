From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Fri, 17 May 2019 11:41:32 +0000
Message-ID: <61114.rc285088450@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r285088450
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -112,12 +113,13 @@ in
> [...]
> -  fog-dnsimple = attrs: {
> -    postInstall = ''
> -      cd $(cat $out/nix-support/gem-meta/install-path)
> -      rm {$out/bin,bin,../../bin}/{setup,console}
> -    '';
> -  };
> +  fog-dnsimple = attrs:
> +    if lib.versionOlder attrs.version "1.0.1" then {

Suggestion: `lib.optionalAttrs`
