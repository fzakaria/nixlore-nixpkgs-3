From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Tue, 23 Jun 2020 04:27:13 +0000
Message-ID: <84542.rc443953997@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc443953792@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc443953792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r443953997
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-kwin/default.nix b/pkgs/desktops/deepin/dde-kwin/default.nix
> @@ -133,6 +133,7 @@ mkDerivation rec {
>    passthru.updateScript = deepin.updateScript { inherit pname version src; };
>  
>    meta = with stdenv.lib; {
> +    broken = true;

Or maybe `broken = lib.versionAtLeast (lib.versions.majorMinor kwindowsystem.version) "5.18";`
