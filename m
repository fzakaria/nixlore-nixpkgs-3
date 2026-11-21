From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Sat, 21 Nov 2026 08:03:38 +0000
Message-ID: <570970.rc4651489416@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4220149963@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4220149963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651489416
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080338.IYptUdyUVpUJBpsVbjVoay0h5S0xGFeHL8IDqBfWY5A@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,69 @@
> [...]
> +  settings ? {
> +    ytdlp_source = "system";
> +    deno_autodownload = false;
> +  },
>  }:
>  
> +let
> +  # Nix does not coerce booleans to strings, unlike integers.

Removed in the updated revision.
