From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 19:31:16 +0000
Message-ID: <581672.rc5112167302@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5109986054@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5109986054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5112167302
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231193116.SY4Cs5PAVtq55vWLgE7p_ezMwcRjSYAI5oiQNG18cTE@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,183 @@
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
> -    # Upstream service: https://github.com/Unpackerr/unpackerr/blob/main/init/systemd/unpackerr.service
>      systemd = {
> +      mounts =
> +        optional (cfg.dataDir != "/var/lib/unpackerr") {

I'd say remove complexity unless someone asks for it.
