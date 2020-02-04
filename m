From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Tue, 04 Feb 2020 22:09:46 +0000
Message-ID: <79115.rc374951525@nixpkgs.nixlore.dev>
In-Reply-To: <79115.rc374274806@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.rc374274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r374951525
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -120,85 +62,21 @@ rec {
> [...]
> -  };
> +  firefox-esr-52 = throw ''
> +    firefoxPackages.firefox-esr-52 was removed as it's an unsupported ESR with
> +    open security issues. If you need it because you need to run some plugins
> +    not having been ported to WebExtensions API, import it from an older
> +    nixpkgs checkout still containing it.
> +  '';
> +  firefox-esr-60 = throw "firefoxPackages.firefox-esr-60 was removed as it's an unsupported ESR with open security issues.";

fixed.
