From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Thu, 06 Feb 2020 22:45:18 +0000
Message-ID: <79115.rc376124295@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.84af9839e029@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.84af9839e029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r376124295
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -116,89 +58,25 @@ rec {
> [...]
> -
> -    meta.knownVulnerabilities = [ "Support ended in August 2018." ];
>    };
> +} // lib.optionalAttrs (config.allowAliases or true) {
> +  #### ALIASES
> +  #### remove after 20.03 branchoff
> +  icecat = throw "firefoxPackages.icecat was removed as even it's latest upstream version is based on an unsupported ESR release with open security issues.";
> +  icecat-52 = throw "firefoxPackages.icecat was removed as even it's latest upstream version is based on an unsupported ESR release with open security issues.";

```suggestion
  icecat-52 = throw "firefoxPackages.icecat was removed as even its latest upstream version is based on an unsupported ESR release with open security issues.";
```
