From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node service: apc_nis plugin is enabled and throws errors
Date: Thu, 12 Oct 2017 21:03:07 +0000
Message-ID: <23049.c336266757@nixpkgs.nixlore.dev>
In-Reply-To: <23049@nixpkgs.nixlore.dev>
References: <23049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23049#issuecomment-336266757
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround I now use, which disables the plugin:
```
  services.munin-node.extraConfig = ''
    # Ignore the apc_nis plugin, as it throws errors as I don't have an UPS.
    # It's there because munin-node-configure is called with the contrib group,
    # and the plugin has no method to check whether there's a compatible UPS available.
    ignore_file ^apc_nis$
  '';
```
