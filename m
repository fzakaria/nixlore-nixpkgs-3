From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 19 Oct 2026 15:31:41 +0000
Message-ID: <525946.rc4315719620@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.226cc4046c5a@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.226cc4046c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4315719620
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019153141.YBVkj8cztaZvPJpc9YF3NCmfLjNAvoNp24EnhAEcGy8@z>

> diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
> @@ -1,15 +1,24 @@
> [...]
>    versionCheckHook,
>    nix-update-script,
> +  withJournald ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
>  }:
>  
> +let
> +  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
> +  systemdLibs' = systemdLibs.override { withCompression = true; };

#571072 has landed in master.
