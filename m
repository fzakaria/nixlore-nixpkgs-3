From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sun, 11 Oct 2026 15:54:21 +0000
Message-ID: <570970.rc4242197812@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4220149963@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4220149963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4242197812
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011155421.WftcwgktJOzr177bKp34y9KO9241w8PPe2oIe30scWI@z>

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

100% agreed
