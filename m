From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bb, diod, masscan, pdns-recursor and 3 more: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 21:00:12 +0000
Message-ID: <605529.rc5007875304@nixpkgs.nixlore.dev>
In-Reply-To: <605529.patch.31c1913af80c@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev> <605529.patch.31c1913af80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529#discussion_r5007875304
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
> @@ -59,8 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
>    configureFlags = [
>      "--enable-reproducible"
>      "--enable-systemd"
> +    "ac_cv_path_SYSTEMCTL=${lib.getExe' systemd "systemctl"}"
>      "--enable-dns-over-tls"
>      "--with-boost=${boost.dev}"
> +    "ac_cv_path__libcurl_config=${lib.getExe' (lib.getDev curl) "curl-config"}"

This also seems unnecessary, the configure script is able to find `curl-config` without this.
