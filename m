From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 12 Mar 2020 09:37:46 +0000
Message-ID: <82379.rc391498889@nixpkgs.nixlore.dev>
In-Reply-To: <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev> <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#discussion_r391498889
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -113,22 +139,22 @@ in {
> [...]
> +          cat ${cfg.settings.Selector}.txt
>            echo "-------------------------------------------------------------"
>          fi
>        '';
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.opendkim}/bin/opendkim ${escapeShellArgs args}";
> +        ExecStart = "${pkgs.opendkim}/bin/opendkim -x ${escapeShellArg configFile}";

I think you can/should drop the `escapeShellArgs` call.
