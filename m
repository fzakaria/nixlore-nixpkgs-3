From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Fri, 20 Nov 2026 17:25:19 +0000
Message-ID: <589125.rc4645569555@nixpkgs.nixlore.dev>
In-Reply-To: <589125.patch.8c8dde088462@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.patch.8c8dde088462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4645569555
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120172519.Dp-L-WoZQ_YPNKLfFgM_cEpqKWxvuE6F_PG5mea_sUk@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -176,9 +209,15 @@ stdenv.mkDerivation (
>  
>        makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
>          --add-flags "$out"/libexec/t3code/apps/desktop \
> +        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
>          --inherit-argv0
>      ''

see https://github.com/NixOS/nixpkgs/pull/555921/changes#diff-5c0ee29a52df2e600c7f0ca41b4ab22b1b31068b7f1c1a0c4b8f7091c136bc6cR96-R98

edit: Looking at this again, the outer wrapper in package.nix already (would set if merged) sets this, so we could remove it here unless standalone t3code.unwrapped usage specifically needs it.
