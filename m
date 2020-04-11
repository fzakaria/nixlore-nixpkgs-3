From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 23:42:47 +0000
Message-ID: <82920.rc407123599@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407110180@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407110180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407123599
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${pkgs.jitsi-videobridge}/bin/jitsi-videobridge ${attrsToArgs jvbArgs}";
> +
> +        DynamicUser = true;
> +        User = "jitsi-videobridge";
> +        Group = "jitsi-videobridge";

Dropping it actually generates the same name:) Replacing it with `jitsi-meet` and dropping `SupplementaryGroups` seems to work fine though.
