From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Thu, 11 Jun 2020 18:58:46 +0000
Message-ID: <71328.rc439004493@nixpkgs.nixlore.dev>
In-Reply-To: <71328.rc357696931@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.rc357696931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r439004493
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,26 @@
> [...]
> +      description = "Network Namespace: ${netns}";
> +      before = [ "network-pre.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = "${pkgs.iproute}/bin/ip netns add ${strings.escapeShellArg netns}";
> +        ExecStop = "${pkgs.iproute}/bin/ip netns del ${strings.escapeShellArg netns}";

This is usually used to move `wg*` interfaces into a namespace, right?

So it's probably not too much of an issue. Adding a link to these docs sounds like a good idea, but we don't need to copy this paragraph in.
