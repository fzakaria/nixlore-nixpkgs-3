From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 17:36:46 +0000
Message-ID: <44496.rc207743446@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207738933@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207738933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207743446
X-GitHub-Login: Yarny0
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

Not really in this case: `archiving` can also be set to `null`, which means that it will archive only jobs that are flagged for archiving. I fear that `optionalString` will misunderstand `null` as boolean value.
