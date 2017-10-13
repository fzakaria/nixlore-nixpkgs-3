From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djbdns: fix root server list at build time
Date: Fri, 13 Oct 2017 09:30:16 +0000
Message-ID: <30379.rc144506537@nixpkgs.nixlore.dev>
In-Reply-To: <30379.patch.c2f2726c2e11@nixpkgs.nixlore.dev>
References: <30379@nixpkgs.nixlore.dev> <30379.patch.c2f2726c2e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30379#discussion_r144506537
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -18,10 +18,13 @@ let
> [...]
> -      awk '/^.?.ROOT-SERVERS.NET/ { print $4 }' ${pkgs.dns-root-data}/root.hints > $out/servers/@
> +    # if a list of root servers was not provided in config, copy it
> +    # over. (this is also done by dnscache-conf, but we 'rm -rf
> +    # /var/lib/dnscache/root' below & replace it wholesale with this,
> +    # so we have to ensure servers/@ exists ourselves.)
> +    if [ ! -e $out/servers/@ ]; then
> +      #note: symlink does not work, not sure why
> +      cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;

Symlink would not work because of chroot. I added this comment to commit I pushed on master.
