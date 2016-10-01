From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: init at 4.0.1
Date: Sat, 01 Oct 2016 15:24:02 +0000
Message-ID: <18718.rc81451937@nixpkgs.nixlore.dev>
In-Reply-To: <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
References: <18718@nixpkgs.nixlore.dev> <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18718#discussion_r81451937
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -0,0 +1,50 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network.target" "mysql.service" "postgresql.service" "openldap.service"];
> +
> +      serviceConfig = {
> +        Restart="on-failure";
> +        RestartSec="1";
> +        StartLimitInterval="0";
> +        PrivateTmp=true;

This is unnecessary because of the chroot.
