From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Tue, 10 Dec 2019 04:59:11 +0000
Message-ID: <75384.rc355844510@nixpkgs.nixlore.dev>
In-Reply-To: <75384.rc355663184@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.rc355663184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r355844510
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -99,17 +99,34 @@ in {
> [...]
> +        # Security
> +        NoNewPrivileges = true;
> +        # Sanboxing
> +        ProtectSystem = "full";
> +        ProtectHome = true;
>          RuntimeDirectory = "unit";
>          RuntimeDirectoryMode = "0750";
> +        RuntimeDirectoryPreserve = "yes";

During debugging, sometimes an error occurs:
```
дек 08 23:03:23 NixOS-Test unitd[8140]: 2019/12/08 23:03:23 [info] 8140#8140 unit started
дек 08 23:03:23 NixOS-Test unitd[8140]: 2019/12/08 23:03:23 [alert] 8140#8140 unlink("/run/unit/unit.pid") failed (2: No such file or directory)
дек 08 23:03:23 NixOS-Test unitd[8140]: ^[[0;1;39m[alert] 8140#8140 unlink("/run/unit/unit.pid") failed (2: No such file or directory)
дек 08 23:03:23 NixOS-Test systemd[1]: ^[[0;1;39m^[[0;1;39munit.service: Main process exited, code=exited, status=1/FAILURE
```
As a result, it is not clear - the process can`t create a folder `/run/unit`, or the problem is different
