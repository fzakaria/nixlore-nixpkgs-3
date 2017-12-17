From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.2.3 -> 1.3.2
Date: Sun, 17 Dec 2017 17:59:39 +0000
Message-ID: <32742.rc157375224@nixpkgs.nixlore.dev>
In-Reply-To: <32742.rc157351115@nixpkgs.nixlore.dev>
References: <32742@nixpkgs.nixlore.dev> <32742.rc157351115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32742#discussion_r157375224
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/static-root-path.patch b/pkgs/applications/version-management/gitea/static-root-path.patch
> @@ -2,12 +2,12 @@ diff --git i/modules/setting/setting.go w/modules/setting/setting.go
> [...]
>   	LocalURL = sec.Key("LOCAL_ROOT_URL").MustString(defaultLocalURL)
>   	OfflineMode = sec.Key("OFFLINE_MODE").MustBool()
>   	DisableRouterLog = sec.Key("DISABLE_ROUTER_LOG").MustBool()
> --	StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString(workDir)
> +-	StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString(AppWorkPath)
>  +	StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString("@data@")
> - 	AppDataPath = sec.Key("APP_DATA_PATH").MustString("data")
> +	AppDataPath = sec.Key("APP_DATA_PATH").MustString(path.Join(AppWorkPath, "data"))

Err wait, nevermind. AppDataPath we don't want in the store. The whole point for replacing StaticRootPath was because it writes those files in the build there. This is correct as-is unless someone disagrees.
