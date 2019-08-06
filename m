From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 15:01:02 +0000
Message-ID: <65397.rc311113519@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309783983@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309783983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r311113519
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +    };
> +
> +    systemd.services.wwsympa = mkIf usingNginx {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "sympa.service" ];
> +      restartTriggers = [ mainConfig cfg.database.passwordFile ];
> +      serviceConfig = {
> +        Type = "forking";

Yes, the documentation states that:
```
       -n      No forking should take place (for daemontools)
```
There are [ways around it](https://nileshgr.com/2016/07/09/systemd-fastcgi-multiple-processes) but the complexity compared to `forking` is probably not worth it. Will bring `forking` back.
