From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 23 Dec 2026 23:57:49 +0000
Message-ID: <560397.rc5040103455@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r5040103455
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -60,6 +108,10 @@ in
>  
>        settings = mkOption {
>          type = types.submodule {
> +          imports = [
> +            (lib.mkRenamedOptionModule [ "server" "basicAuthUsername" ] [ "server" "authUsername" ])
> +            (lib.mkRenamedOptionModule [ "server" "basicAuthPasswordFile" ] [ "server" "authPasswordFile" ])

this is getting triggered even though i dont have any of the two options defined
