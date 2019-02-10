From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sun, 10 Feb 2019 00:43:44 +0000
Message-ID: <54425.rc255319349@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc254949788@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc254949788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r255319349
X-GitHub-Login: eadwu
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

Not really someone who actively uses Python, but looking at the code [1], there is a possibility that the local `config.ini` overrides the global configuration. However, I don't see any `config.ini`s (`find -name '*.ini'`) in the output derivation so I believe it shouldn't matter.

The login/register links in meta.sr.ht work fine for me, however, there is a "broken" link that leads to `sr.ht` instead of `/login`

[1] https://git.sr.ht/~sircmpwn/core.sr.ht/tree/master/srht/config.py#L12
