From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Thu, 08 Oct 2026 14:23:16 +0000
Message-ID: <570970.rc4220149963@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.91af733956c6@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.91af733956c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4220149963
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008142316.Q0-RnVh7yB_WWVxSBEwM0VT28j5ps19jWnw-damIFhg@z>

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

Unnecessary comment
