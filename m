From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Tue, 12 Mar 2019 15:31:33 +0000
Message-ID: <56922.rc264739320@nixpkgs.nixlore.dev>
In-Reply-To: <56922.rc264733081@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.rc264733081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r264739320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,93 @@
> [...]
> +        --add-flags "--config=${configFile}" \
> +        --add-flags "--socket=${socketFile}"
> +      makeWrapper ${cfg.package}/bin/keymgr "$out/bin/keymgr" \
> +        --add-flags "--config=${configFile}"
> +      for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck
> +      do
> +        ln -s "${cfg.package}/bin/$executable" "$out/bin/$executable"
> +      done

Actually, what we could additionally build is the html docs, i.e. offline version of https://www.knot-dns.cz/documentation/  I can modify the `knot-dns` expression to produce those, if you find them useful.
