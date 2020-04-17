From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 15:56:56 +0000
Message-ID: <70754.rc410316159@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc410052901@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc410052901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410316159
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  qmakeFlags = [
> +    "CONFIG+=no_docs"
> +  ];
> +
> +  preConfigure = ''
> +    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
> +    substituteInPlace src/src.pro --replace '$$[QT_INSTALL_BINS]' '${qtdeclarative.dev}/bin'

They are not needed anymore. You are right. Probably I forgot to pull latest changes before testing.
