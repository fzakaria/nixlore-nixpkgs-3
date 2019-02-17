From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Sun, 17 Feb 2019 17:41:13 +0000
Message-ID: <55584.rc257515146@nixpkgs.nixlore.dev>
In-Reply-To: <55584.patch.4dc1971211d6@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev> <55584.patch.4dc1971211d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#discussion_r257515146
X-GitHub-Login: ryantm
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

Can you add a description and use https for the homepage url?
