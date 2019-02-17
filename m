From: "KnairdA" <KnairdA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Sun, 17 Feb 2019 19:01:23 +0000
Message-ID: <55584.rc257518199@nixpkgs.nixlore.dev>
In-Reply-To: <55584.rc257515146@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev> <55584.rc257515146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#discussion_r257518199
X-GitHub-Login: KnairdA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/rocs.nix b/pkgs/applications/kde/rocs.nix
> @@ -0,0 +1,25 @@
> [...]
> +    qtbase qtscript qtquickcontrols qtwebkit qtxmlpatterns grantlee
> +    kxmlgui kcrash kdeclarative karchive ktexteditor kguiaddons
> +  ];
> +  postInstall = ''
> +    wrapProgram $out/bin/rocs --prefix QT_PLUGIN_PATH ":" "${qtbase.bin}/${qtbase.qtPluginPrefix}:$out/${qtbase.qtPluginPrefix}"
> +  '';
> +  meta = with lib; {
> +    homepage = http://www.kde.org;

Sure, I'll get on that as soon as I find the time to get it running in a minimal environment.
