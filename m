From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peervpn: init at 0.044
Date: Thu, 03 Nov 2016 05:35:16 +0000
Message-ID: <19971.rc86288078@nixpkgs.nixlore.dev>
In-Reply-To: <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
References: <19971@nixpkgs.nixlore.dev> <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19971#discussion_r86288078
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/peervpn/default.nix b/pkgs/tools/networking/peervpn/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = "install -D peervpn $out/bin/peervpn";
> +
> +  meta = with stdenv; {
> +    description = "An open source peer-to-peer VPN";
> +    homepage = https://peervpn.net;
> +    maintainers = with lib.maintainers; [ hce ];
> +    platforms = lib.platforms.unix;
> +    license = licenses.gpl3;

This introduces an evaluation error, see travis logs: https://travis-ci.org/NixOS/nixpkgs/jobs/171762550#L170

Either use `licenses.gpl3` or use `meta = with stdenv.lib;` above (and remove the `lib` references in the `meta` attribute values)
