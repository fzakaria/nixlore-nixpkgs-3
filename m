From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Mon, 05 Dec 2016 12:36:20 +0000
Message-ID: <20888.rc90855936@nixpkgs.nixlore.dev>
In-Reply-To: <20888.rc90795565@nixpkgs.nixlore.dev>
References: <20888@nixpkgs.nixlore.dev> <20888.rc90795565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888#discussion_r90855936
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -160,6 +167,31 @@ in {
>              if activated.
>            '';
>          };
> +
> +        resample-method = mkOption {
> +          type = types.str;

that’s why I propose just having a `config` and not copy items with potentially out-of-date defaults when upstream decides to change them.
