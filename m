From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 00:12:35 +0000
Message-ID: <38586.rc179967340@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110306302@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110306302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179967340
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,196 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile}";
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilitiesBoundingSet = "CAP_NET_BIND_SERVICE";
> +        User = "stubby";

Since the user now doesn't require any directory, you can remove the whole `users.extraUsers..` part, and as suggested by @Mic92 use systemd's DynamicUser feature (documented in `man systemd.exec`). Just setting `serviceConfig.DynamicUser = true;` should do it. Then this `User = ` can also be removed.
