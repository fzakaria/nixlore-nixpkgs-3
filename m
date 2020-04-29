From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 29 Apr 2020 23:18:01 +0000
Message-ID: <82920.rc417667270@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc415282331@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc415282331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417667270
X-GitHub-Login: mmilata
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

Added check for the required variables to the latest version. Can't promise this part won't change again since the secret distribution seems to be rather tricky.
