From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Sat, 08 Aug 2020 15:49:40 +0000
Message-ID: <88783.rc467477527@nixpkgs.nixlore.dev>
In-Reply-To: <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r467477527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  configureFlags = [ "--with-gtk=${gtkVersion}" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Ayatana Application Indicators Shared Library";
> +    homepage = "https://github.com/AyatanaIndicators/libayatana-appindicator";
> +    changelog = "https://github.com/AyatanaIndicators/libayatana-appindicator/blob/${version}/ChangeLog";
> +    license = [ licenses.gpl3 licenses.lgpl21 ];

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
