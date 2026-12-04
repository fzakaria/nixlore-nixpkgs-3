From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wiki-js_3: init at 3.6.1
Date: Fri, 04 Dec 2026 13:03:12 +0000
Message-ID: <593662.rc4800151621@nixpkgs.nixlore.dev>
In-Reply-To: <593662.patch.91ab2ab39da0@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev> <593662.patch.91ab2ab39da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662#discussion_r4800151621
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130312.ZugnqHoG6FzUhUGncxzbZJsFDjIuIq_0MwaWpqyHOOs@z>

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -9,6 +9,28 @@ with lib;
>  
>  let
>    cfg = config.services.wiki-js;
> +  serviceExecV2 = {
> +    ExecStartPre = [
> +      "${lib.getExe' pkgs.coreutils "ln"} -sf ${configFile} /var/lib/${cfg.stateDirectoryName}/config.yml"

Why not tmpfiles?
