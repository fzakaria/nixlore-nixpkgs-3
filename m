From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 22 Mar 2020 15:28:58 +0000
Message-ID: <82920.rc396106283@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030289@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396106283
X-GitHub-Login: mmilata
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

It can't be only in `/var/lib/prosody` because it is `drwx------ 3 prosody prosody` so the other components (using `DynamicUser`) wouldn't be able to access it.

Stateful `/etc` - fair point, I'l move this to `/var/lib/jitsi`. Prosody would be able to read it from there too if we add it to the `jitsi-meet` group.
