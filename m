From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Mon, 06 Aug 2018 10:27:59 +0000
Message-ID: <44496.rc207843499@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207738933@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207738933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207843499
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
> @@ -0,0 +1,263 @@
> [...]
> +    requires = [ "hylafax-spool.service" ];
> +    wantedBy = mkIf cfg.faxqclean.enable.spoolInit requires;
> +    startAt = mkIf (cfg.faxqclean.enable.frequency!=null) cfg.faxqclean.enable.frequency;
> +    serviceConfig.ExecStart = concatStringsSep " " [
> +      ''${cfg.package}/spool/bin/faxqclean''
> +      ''-q "${cfg.spoolAreaPath}"''
> +      ''-v''
> +      (optionalString (cfg.faxqclean.archiving!=false) ''-a'')

Could you make it a `enum` instead of boolean option? `faxqclean.archiving = null;` is not so self-explaining.
