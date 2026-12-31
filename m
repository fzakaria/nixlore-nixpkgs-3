From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 17:30:31 +0000
Message-ID: <607250.rc5111325014@nixpkgs.nixlore.dev>
In-Reply-To: <607250.rc5109624770@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.rc5109624770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5111325014
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +        if has_own {
> +            return None;
> +        }
> +        installed(name)
> +    }' \
> +        'pub(crate) fn without_own(name: &str, _has_own: bool) -> Option<Installed> {
> +        installed(name)
> +    }'

Honestly, it's my first time packaging for Nixpkgs; parts of the package/patches were AI-assisted, and I made sure it built and ran locally to verify it works. As for this comment, i locked MDM to Nix-provided helpers (`yt-dlp`, `ffmpeg`, `gallery-dl`, `deno`) and disabled MDM's helper updater/downloader
