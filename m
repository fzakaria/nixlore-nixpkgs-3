From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Mon, 16 Mar 2020 09:46:56 +0000
Message-ID: <82379.rc392892865@nixpkgs.nixlore.dev>
In-Reply-To: <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev> <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#discussion_r392892865
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -91,6 +104,22 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    services.opendkim.settings = {

Can we set a default UMask of 002 here? That way the socket created by the daemon will be accessible by its group (which we also set by default). See #27260
