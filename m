From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-clip: init at 2.5.0
Date: Sat, 12 Dec 2026 17:10:52 +0000
Message-ID: <599953.rc4899604630@nixpkgs.nixlore.dev>
In-Reply-To: <599953.patch.fa72b3f20552@nixpkgs.nixlore.dev>
References: <599953@nixpkgs.nixlore.dev> <599953.patch.fa72b3f20552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599953#discussion_r4899604630
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212171052.ppJT1LaWp-b7avHG2gwYeiqXTzcb73d9ZP6XKKWvVSg@z>

> diff --git a/pkgs/desktops/lxqt/lxqt-clip/default.nix b/pkgs/desktops/lxqt/lxqt-clip/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/lxqt/lxqt-clip";
> +    description = "LXQt clipboard history applet";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;
> +    teams = [ lib.teams.lxqt ];
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "lxqt-clip";
  version = "2.5.0";

  src = fetchFromGitHub {
    owner = "lxqt";
    repo = "lxqt-clip";
    tag = finalAttrs.version;
    hash = "sha256-g+gv4OJhqyUvPcpD7tXR6DovwROCUPB7k7M6HAaRI80=";
  };

  nativeBuildInputs = [
    cmake
    lxqt-build-tools
    qttools
    wrapQtAppsHook
  ];

  buildInputs = [
    kwindowsystem
    kguiaddons
    liblxqt
    libqtxdg
    qtsvg
    qtwayland
  ];

  passthru.updateScript = gitUpdater { };

  meta = {
    homepage = "https://github.com/lxqt/lxqt-clip";
    description = "LXQt clipboard history applet";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    mainProgram = "lxqt-clip";
    teams = [ lib.teams.lxqt ];
  };
})
```

Use finalAttrs instead of rec, tag instead of rev, and add `mainProgram = "lxqt-clip";
`
