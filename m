From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 25 Oct 2019 12:54:29 +0000
Message-ID: <68327.rc339036971@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc336287239@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc336287239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r339036971
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +      });
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d  /run/moin            0750 ${user} ${group} - -"
> +      "d  ${dataDir}           0550 ${user} ${group} - -"
> +    ]
> +    ++ (concatLists (flip mapAttrsToList cfg.wikis (wikiIdent: wiki: [

The `data` dir is supposed to be migrated to newer version using
`moin --config-dir=/path/to/config_dir --wiki-url=wiki.example.org/ migration data`.
Not sure whether we should do this automatically, however the `C` should be fine here for manual migrations.

Regarding the `underlay` dir the docs suggest to replace it with the one from the newer version. We can make `preStart` always replace it at the cost of slower startup. Symlinking doesn't work unfortunately.

References:
* https://github.com/moinwiki/moin-1.9/blob/master/docs/README.migration
* https://master19.moinmo.in/HelpOnUpdating
