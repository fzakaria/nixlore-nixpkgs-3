From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Sat, 25 Feb 2017 23:02:28 +0000
Message-ID: <23188.rc103090838@nixpkgs.nixlore.dev>
In-Reply-To: <23188.patch.77ee6e406ec1@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.patch.77ee6e406ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103090838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/30_conf b/pkgs/applications/audio/yasr/30_conf
> @@ -0,0 +1,22 @@
> [...]
> +@@ -55,13 +55,13 @@ cursor tracking=full
> + #synthesizer=doubletalk
> + #synthesizer=bns
> + #synthesizer=apollo
> +-synthesizer=emacspeak server
> +-#synthesizer=speech dispatcher
> ++#synthesizer=emacspeak server
> ++synthesizer=speech dispatcher

does these configuration changes also make sense for Nixos? Is `speech` to be preferred over `emacspeak`?
 At least the `shell=/bin/bash` should be `shell=/bin/sh` (sh is symlink to bash)
