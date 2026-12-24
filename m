From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Thu, 24 Dec 2026 00:12:05 +0000
Message-ID: <560397.rc5040205969@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r5040205969
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -11,17 +11,65 @@ let
> [...]
> +        settings:
> +        lib.recursiveUpdate settings {
> +          server.basicAuthEnabled = null;
> +          server.basicAuthUsername = null;
> +          server.basicAuthPasswordFile = null;
> +          server.authPasswordFile = null;
> +          server.authPassword =
> +            if (settings.server.authMode == "basic_auth" || settings.server.authMode == "simple_login") then

what about `ui_login`?
