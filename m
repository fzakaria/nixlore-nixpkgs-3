From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Fri, 16 Nov 2018 18:19:39 +0000
Message-ID: <50382.rc234302239@nixpkgs.nixlore.dev>
In-Reply-To: <50382.rc233816530@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.rc233816530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r234302239
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
> @@ -0,0 +1,60 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      # needs ping
> +      path = [ pkgs.iputils ];
> +
> +      serviceConfig = {
> +        Restart = "on-abort";
> +        ExecStart = "${pkgs.spruned}/bin/spruned ${cliArgs}";

ok I'll try to take another pass at this and patch spruned to use /run/wrappers/bin/ping and switch to DynamicUser. Why DynamicUser instead of a user service?
