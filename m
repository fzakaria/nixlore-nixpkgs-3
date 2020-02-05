From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 10:29:34 +0000
Message-ID: <79115.rc375174804@nixpkgs.nixlore.dev>
In-Reply-To: <79115.rc374274806@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.rc374274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r375174804
X-GitHub-Login: worldofpeace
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

Ah, this is because
```
all-packages.nix
ficecat-unwrapped = firefoxPackages.icecat;
icecat = wrapFirefox icecat-unwrapped { };
```

@flokli You have to remove the `firefox-esr-60`, `icecat-52`, and `icecat` attributes in `all-packages.nix` too.

What you can do is keep the `throws` exactly as they are here, but do `aliases` in `aliases.nix` to bind
```
icecat-unwrapped = icecat;
icecat = firefoxPackages.icecat; # now everyone gets the throw
```

and mark to remove them next release.
