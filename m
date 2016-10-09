From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 09 Oct 2016 15:41:12 +0000
Message-ID: <19392.rc82524863@nixpkgs.nixlore.dev>
In-Reply-To: <19392.rc82523803@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.rc82523803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r82524863
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
> @@ -0,0 +1,187 @@
> [...]
> +    ## spool
> +    cp -r ${pkgs.hylafaxp}/share/hylafax/var/spool/hylafax /var/spool
> +    cat ${etcConfig} - > /var/spool/hylafax/etc/config
> +    cat ${etcHostsHfaxd} - > /var/spool/hylafax/etc/hosts.hfaxd
> +    ${pkgs.ghostscript}/bin/gs -q -sDEVICE=tiffg3 -sFONTPATH="${pkgs.ghostscript}/share/ghostscript/fonts ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Init ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/lib ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Font ${pkgs.ghostscript}/share/ghostscript/fonts ${pkgs.ghostscript}/share/fonts/default/ghostscript ${pkgs.ghostscript}/share/fonts/default/Type1 ${pkgs.ghostscript}/share/fonts/default/TrueType" /var/spool/hylafax/bin/genfontmap.ps > /var/spool/hylafax/etc/Fontmap.HylaFAX 2>/dev/null
> +    ${concatStringsSep ";" (zipListsWith (a: b: "cp " + a + " /var/spool/hylafax/etc/config." + b) etcConfigDevs etcDevs)};
> +    chmod 0755 /var/spool/hylafax
> +    ls -A /var/spool/hylafax/ | grep -v -E 'recvq|log' | ${pkgs.gawk}/bin/awk '{print "/var/spool/hylafax/"$1}' | xargs chmod -R 0755

@Mic92 It's also good but I prefer it my way since it's easier to understand and maintain.

@joachifm I've considered this previously and decided I'd like to avoid bash-only features when possible.

Unless you guys can produce a solution that doesn't depend on regex matching (compute) or that walks only the one time (disk io), I'm sticking with the choice I find easiest to maintain.
