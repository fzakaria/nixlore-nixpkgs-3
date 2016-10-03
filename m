From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 14:51:33 +0000
Message-ID: <19176.rc81566159@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480411@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81566159
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    systemd.services.opentracker = {
> +      description = "opentracker server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartIfChanged = true;
> +      serviceConfig = {
> +        Type = "simple";

fixed
