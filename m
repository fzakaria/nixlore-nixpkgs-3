From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix rmilter socket path, add deprecation notice
Date: Sun, 23 Sep 2018 13:43:38 +0000
Message-ID: <47180.rc219699477@nixpkgs.nixlore.dev>
In-Reply-To: <47180.patch.868040ee22fe@nixpkgs.nixlore.dev>
References: <47180@nixpkgs.nixlore.dev> <47180.patch.868040ee22fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47180#discussion_r219699477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
> @@ -193,6 +193,9 @@ in
>    config = mkMerge [
>  
>      (mkIf cfg.enable {
> +      warnings = [
> +        ''`config.serivces.rmilter' is deprecated, `rmilter' deprecated and unsupported by upstream, and would be removed from next releases ''

`config.services.rmilter` and `will be removed`.
