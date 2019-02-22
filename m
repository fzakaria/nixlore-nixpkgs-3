From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Fri, 22 Feb 2019 18:07:13 +0000
Message-ID: <55936.rc259452790@nixpkgs.nixlore.dev>
In-Reply-To: <55936.rc257539233@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.rc257539233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r259452790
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

As far as I understand yes.
BTW that brings me to anther question: Should potentially dependent services like mpd and mopidy be put in the `Before` list? I did not do this initially because the module does not know if those are actually configured to output to snapcast if enabled. But I guess that this is usually what people would want. What do you think?
