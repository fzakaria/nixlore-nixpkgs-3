From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Thu, 29 Aug 2019 16:42:15 +0000
Message-ID: <67461.rc319167918@nixpkgs.nixlore.dev>
In-Reply-To: <67461.rc318255968@nixpkgs.nixlore.dev>
References: <67461@nixpkgs.nixlore.dev> <67461.rc318255968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461#discussion_r319167918
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +      owner_request_special = "no";
> +    };
> +
> +    systemd.services.mailman = {
> +      description = "GNU Mailman Master Process";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = "install -d -o mailman -g mailman -m 750 /var/lib/mailman";

done
