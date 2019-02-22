From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Fri, 22 Feb 2019 02:55:43 +0000
Message-ID: <55936.rc259198112@nixpkgs.nixlore.dev>
In-Reply-To: <55936.rc257539233@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.rc257539233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r259198112
X-GitHub-Login: infinisil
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

> "exec" would start dependent services too early

What do you mean by that? What's "exec" and what's "notify"?
