From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 23 Oct 2016 07:59:02 +0000
Message-ID: <19392.rc84591797@nixpkgs.nixlore.dev>
In-Reply-To: <19392.rc84574081@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.rc84574081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r84591797
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
> @@ -0,0 +1,262 @@
> [...]
> +    chown -R "uucp:uucp" "/etc/hylafax"
> +    chmod -R 0755 /etc/hylafax
> +    ## spool
> +    cp -r ${pkgs.hylafaxp}/share/hylafax/var/spool/hylafax /var/spool
> +    ${if (config.services.hylafaxp.config != "") then "cat ${_config} - > /var/spool/hylafax/etc/config" else ""}
> +    ${if (config.services.hylafaxp.hfaxd.hosts != "") then "cat ${_hosts_hfaxd} - > /var/spool/hylafax/etc/hosts.hfaxd" else ""}
> +    ${if (config.services.hylafaxp.faxDispatch != "") then "cat ${_FaxDispatch} - > /var/spool/hylafax/etc/FaxDispatch" else ""}
> +    ${pkgs.ghostscript}/bin/gs -q -sDEVICE=tiffg3 -sFONTPATH="${pkgs.ghostscript}/share/ghostscript/fonts ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Init ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/lib ${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Font ${pkgs.ghostscript}/share/ghostscript/fonts ${pkgs.ghostscript}/share/fonts/default/ghostscript ${pkgs.ghostscript}/share/fonts/default/Type1 ${pkgs.ghostscript}/share/fonts/default/TrueType" /var/spool/hylafax/bin/genfontmap.ps > /var/spool/hylafax/etc/Fontmap.HylaFAX 2>/dev/null

We need ghostscript to produce font names and paths depending on what's available on the system and the specific ghostscript package version.
