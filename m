From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.bdanmaku: 0-unstable-2025-01-15 -> 0-unstable-2026-12-29
Date: Wed, 30 Dec 2026 02:17:55 +0000
Message-ID: <609173.rc5093506574@nixpkgs.nixlore.dev>
In-Reply-To: <609173.patch.25ddf4283a90@nixpkgs.nixlore.dev>
References: <609173@nixpkgs.nixlore.dev> <609173.patch.25ddf4283a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609173#discussion_r5093506574
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230021755.1TVovC02ti67WNa5_lX6Ocu1oQSImYT01T2tK7RymV8@z>

> diff --git a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
> @@ -25,7 +26,9 @@ buildLua {
>      (lib.makeBinPath [ biliass ])
>    ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = writeShellScript "update-bdanmaku" ''
> +    exec ${lib.getExe nix-update} --version=branch=master mpvScripts.bdanmaku
> +  '';

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch=master" ];
  };
```
