From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:56:45 +0000
Message-ID: <82920.rc407110180@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407110180
X-GitHub-Login: flokli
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

If this group isn't used anywhere, you can just drop the line, a temporary one with a less interesting name will be generated - or just make it `jitsi-meet` maybe?
