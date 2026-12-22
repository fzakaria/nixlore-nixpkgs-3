From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libical: 3.0.20 -> 4.0.9
Date: Tue, 22 Dec 2026 23:07:14 +0000
Message-ID: <606100.rc5025189209@nixpkgs.nixlore.dev>
In-Reply-To: <606100@nixpkgs.nixlore.dev>
References: <606100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606100#discussion_r5025189209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222230714.wKlPhhH7NE3Oo_03WQMki0Yf9-tP9QgGNwtaHk7RYxM@z>

> diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
> @@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      atk
>      cairo
> -    evolution-data-server-gtk4
> +    (evolution-data-server-gtk4.override { libical = libical_3; })

Why override it here?
