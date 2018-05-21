From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partition-manager: 3.0.1 -> 3.3.1
Date: Mon, 21 May 2018 23:50:39 +0000
Message-ID: <40895.rc189744247@nixpkgs.nixlore.dev>
In-Reply-To: <40895.patch.d0b6e7e65b77@nixpkgs.nixlore.dev>
References: <40895@nixpkgs.nixlore.dev> <40895.patch.d0b6e7e65b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40895#discussion_r189744247
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
> @@ -1,26 +1,36 @@
> [...]
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
> +
> +  # refer to kpmcore for the use of eject
> +  buildInputs = [ eject libatasmart utillinux makeWrapper ];
> +  propagatedBuildInputs = [ kconfig kcrash kinit kpmcore ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/partitionmanager" --prefix QT_PLUGIN_PATH : "${kpmcore}/lib/qt-5.${lib.versions.minor qtbase.version}/plugins"

With this, the program is wrapped twice: once by `wrapGAppsHook` (why, it's a KDE app?) and once by `makeWrapper`. Looks quite ugly. Any chance you can make it work with only one wrapper?
