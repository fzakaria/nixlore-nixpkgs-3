From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 14:23:20 +0000
Message-ID: <58195.rc269587932@nixpkgs.nixlore.dev>
In-Reply-To: <58195.rc269387885@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.rc269387885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269587932
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -81,6 +83,25 @@ let
> [...]
> +        // User customization
> +        ${extraPrefs}
> +      '';
> +
> +      firefox-user-config = runCommand "firefox-user-config" {} ''
> +        mkdir $out
> +        cat > "$out/policies.json" < ${policiesJson}
> +        cat > "$out/mozilla.cfg" < ${mozillaCfg}

For no reason in particular. The two are mostly interchangeable.
If `cp` is preferred over `cat`, I can change it.
Depending on your viewpoint `cp` is the more complex tool I guess.
