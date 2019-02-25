From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Mon, 25 Feb 2019 08:10:41 +0000
Message-ID: <55936.rc259711586@nixpkgs.nixlore.dev>
In-Reply-To: <55936.rc257539233@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.rc257539233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r259711586
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -0,0 +1,219 @@
> [...]
> +      description = "Snapserver";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.snapcast}/bin/snapserver --daemon ${optionString}";
> +        Type = "forking";

Systemd already has that condition internally, I don't see a reason to duplicate that logic in the modules.
