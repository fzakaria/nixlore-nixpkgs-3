From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 30 Apr 2020 12:11:31 +0000
Message-ID: <82920.rc417963038@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc417930574@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc417930574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417963038
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,362 @@
> [...]
> +        saslauth = mkDefault true;
> +        tls = mkDefault true;
> +      };
> +      extraModules = [ "pubsub" ];
> +      extraConfig = ''
> +        certificates = "${config.services.prosody.dataDir}"
> +
> +        Component "conference.${cfg.hostName}" "muc"

@flokli 

> WARNING: Manual installation is not recommended. We recommend following the quick-install document. The current document describes the steps that are needed to install a working deployment, but steps are easy to mess up, and **the debian packages are more up-to-date, where this document is sometimes not updated to reflect latest changes.**

Seems to me like the Debian package should be authoritative, and this PR matches what it does.
