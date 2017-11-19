From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Sun, 19 Nov 2017 16:53:17 +0000
Message-ID: <29401.rc151870365@nixpkgs.nixlore.dev>
In-Reply-To: <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev> <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#discussion_r151870365
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -306,7 +307,7 @@ in
>            description = "Additional environment variables needed by the display manager.";
>          };
>  
> -        logsXsession = mkOption {
> +        logToFile = mkOption {

I think you'll have to add something like
```
mkRenamedOptionModule [ "services" "xserver" "displayManager" "job" "logsXsession" ] [ "services" "xserver" "displayManager" "job" "logsToFile" ];
```
to [rename.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/rename.nix). Otherwise backwards compatibility is broken.

Same with `logToJournal` below.
