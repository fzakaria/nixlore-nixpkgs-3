From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sun, 10 Feb 2019 00:49:04 +0000
Message-ID: <54425.rc255319473@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc254949788@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc254949788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r255319473
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # Just a sample config
> +    config = writeText "config.ini" ''
> +      [meta.sr.ht]
> +      origin=http://meta.sr.ht.local
> +    '';
> +  in ''
> +    # Tests need config option "origin" from "meta.sr.ht"
> +    cp ${config} config.ini

I think I was able to resolve this with service.srht.*.domain settings.
