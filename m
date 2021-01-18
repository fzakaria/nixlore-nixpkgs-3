From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] session-desktop: init at 1.0.8
Date: Mon, 18 Jan 2021 13:13:35 +0000
Message-ID: <83698.rc559557876@nixpkgs.nixlore.dev>
In-Reply-To: <83698.patch.72a674fe5356@nixpkgs.nixlore.dev>
References: <83698@nixpkgs.nixlore.dev> <83698.patch.72a674fe5356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83698#discussion_r559557876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/session.png
> +    substituteInPlace $out/share/applications/session.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop client for Session Messenger";
> +    homepage = https://getsession.org/;
> +    license = licenses.gpl3;

plus or Only?
