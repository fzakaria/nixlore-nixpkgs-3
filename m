From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] account-utils: 1.4.0 -> 1.5.0
Date: Thu, 24 Dec 2026 21:37:04 +0000
Message-ID: <606960.rc5050367433@nixpkgs.nixlore.dev>
In-Reply-To: <606960.rc5050281870@nixpkgs.nixlore.dev>
References: <606960@nixpkgs.nixlore.dev> <606960.rc5050281870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606960#discussion_r5050367433
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -56,14 +57,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    };
>    };
>  
>    meta = {
>      description = "Services, utilities and PAM modules, which allow authentication and account management on systems with the NoNewPrivs flag set (no setuid/setgid binaries)";
>      homepage = "https://github.com/thkukuk/account-utils";
> -    changelog = "https://github.com/thkukuk/account-utils/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/thkukuk/account-utils/blob/${finalAttrs.src.tag}/NEWS";

> that eval only fails if something actually recurses the meta.

This is actually my problem with it: things work when you build and test the change but fail when you do some search over a closure's meta.

But not a big deal.
