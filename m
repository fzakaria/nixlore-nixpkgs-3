From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 15:09:14 +0000
Message-ID: <58552.rc287402745@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287402745
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> +              listen_ports = [ 6881 6889 ];
> +              }
> +          '';
> +          description = ''
> +            Deluge core configuration for the core.conf file. Only has
> +            an effect when <option>services.deluge.declarative</option>
> +            is set to <literal>true</literal>.
> +            String values must be quoted, integer and boolean values must not.

Oh I found something we can link to: https://git.deluge-torrent.org/deluge/tree/deluge/core/preferencesmanager.py#n41

There's all options + the defaults there.
