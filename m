From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 26 Apr 2020 11:01:55 +0000
Message-ID: <82920.rc415282331@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r415282331
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +        Type = "oneshot";
> +      };
> +
> +      script = let
> +        secrets = [ "VIDEOBRIDGE_SECRET" "JICOFO_COMPONENT_SECRET" "JICOFO_USER_SECRET" ];
> +      in
> +      ''
> +        if [ ! -f /var/lib/jitsi-meet/secrets ]; then

Great work! I am really a fan of this module.

I just upgraded and ran into problems because the environment variables were renamed. I wonder if we could make it more robust by

1. checking that all required environment variables are set and if not fail with an error that indicates that you can simply delete the secrets file and execute "systemctl ..." to restart,
2. or appending missing variables to the end of the file.

The only downside I see is when the user overrides the config in a way that they don't even need the secrets. But that is probably best handled by an off switch for this check/logic since it is quite an "off-the-beaten" track config.

Ping me, if you agree and I can provide an appropriate commit based on your PR.
