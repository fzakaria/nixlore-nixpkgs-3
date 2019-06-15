From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:38:55 +0000
Message-ID: <57608.rc294062554@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062554
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> +      version = "${major}${if minor == "" then "" else "." + minor}";
>  
> -  enableParallelBuilding = true;
> +      src = fetchFromGitHub {
> +        owner  = "MusicPlayerDaemon";
> +        repo   = "MPD";
> +        rev    = "v${version}";
> +        sha256 = "1qiigs62pima7pxb6fa7jm0xbgvb7897v89qcl8y2g3gm7sim7g2";

The hash should likely be kept close to `version` (so, for the time being, to `major` and `minor`), to make upgrading easier.
