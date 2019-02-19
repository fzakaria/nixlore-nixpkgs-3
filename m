From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Tue, 19 Feb 2019 16:56:33 +0000
Message-ID: <55936.rc258133791@nixpkgs.nixlore.dev>
In-Reply-To: <55936.rc257539233@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.rc257539233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r258133791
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

For correctness, this has to be "forking" unfortunately. "exec" would start dependent services too early and "notify" is not supported by `snapserver`. Socket activation is difficult to implement because of the multiple ports and pipes the server opens / listens on.
