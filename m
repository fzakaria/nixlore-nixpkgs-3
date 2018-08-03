From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Fri, 03 Aug 2018 18:04:44 +0000
Message-ID: <23590.rc207623747@nixpkgs.nixlore.dev>
In-Reply-To: <23590.rc207405888@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.rc207405888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207623747
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -112,6 +154,8 @@ in
>          HOME_URL="https://nixos.org/"
>          SUPPORT_URL="https://nixos.org/nixos/support.html"
>          BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
> +        IS_SUPPORTED=${toString config.system.nixosState.isSupported}
> +        SUPPORT_STATE="${toString config.system.nixosState.state}"

Also, `toString true` -> "1". You probably want to use `lib.boolToString true` -> "true" instead.
