From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: added option addExtraHosts
Date: Sun, 18 Dec 2016 13:16:16 +0000
Message-ID: <21249.rc92941192@nixpkgs.nixlore.dev>
In-Reply-To: <21249.rc92938416@nixpkgs.nixlore.dev>
References: <21249@nixpkgs.nixlore.dev> <21249.rc92938416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21249#discussion_r92941192
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -19,18 +19,35 @@ let
> [...]
>    };
>  
> +  # Additional /etc/hosts entries for peers with an associated hostname
> +  cjdnsExtraHosts = import (pkgs.runCommand "cjdns-hosts" {}
> +    # Generate a builder that produces an output usable as a Nix string value
> +    ''
> +      exec >$out
> +      echo \'\'

The generated output is intended to look like
```nix
''
  foo bar
''
```
