From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 21:21:53 +0000
Message-ID: <82920.rc396030289@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396030289
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +
> +      script = let
> +        secrets = [ "VIDEOBRIDGE_COMPONENT_SECRET" "JICOFO_COMPONENT_SECRET" "JICOFO_USER_SECRET" ];
> +        prosoDir = config.services.prosody.dataDir;
> +        prosoPkg = config.services.prosody.package;
> +      in
> +      ''
> +        if [ ! -f /etc/jitsi/jitsi-meet-secrets ]; then

Shouldn't we use `"${config.services.prosody.dataDir}/jitsi-meet-secrets"` here instead of hard-coding the path? And why do we have to copy it to the prosody data directory instead of just having it in there?

Usually we do not try to write to `/etc/` stateful information should be within `/var/lib`. In this case likely `/var/lib/jitsi` (or similar).
