From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Sun, 04 Dec 2016 19:58:08 +0000
Message-ID: <20888.rc90784721@nixpkgs.nixlore.dev>
In-Reply-To: <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
References: <20888@nixpkgs.nixlore.dev> <20888.patch.459afcd0dee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888#discussion_r90784721
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -160,6 +167,31 @@ in {
> [...]
> +          type = types.bool;
> +          default = true; # TODO: is this a sane default? using the pa default for now
> +          description = ''
> +            Wether PulseAudio should adjust the sink volume based on playback volumes
> +          '';
> +        };
> +
> +        extraConfig = mkOption {

Instead of going through plaintext splicing, this should use an attribute set and apply a generator after applying all options.
https://github.com/NixOS/nixpkgs/pull/20903
