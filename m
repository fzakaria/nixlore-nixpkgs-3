From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:28:25 +0000
Message-ID: <72889.rc345125295@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345112275@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345112275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345125295
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,56 @@
> [...]
> +    systemd.user.sockets.${socketUnit} = {
> +      description = "Socket for Lorri Daemon";
> +      wantedBy = [ "sockets.target" ];
> +      unitConfig = {
> +        ConditionUser = "!@system";
> +      };
> +      socketConfig = {
> +        ListenStream = "%t/${socketPath}";

See my argument above on why I think we shouldn't use the `${socketPath}` variable, but just hardcode things in here.
