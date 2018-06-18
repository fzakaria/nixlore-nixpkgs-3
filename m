From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: init at 1.2.3
Date: Mon, 18 Jun 2018 14:02:40 +0000
Message-ID: <42162.rc196088891@nixpkgs.nixlore.dev>
In-Reply-To: <42162.rc196084031@nixpkgs.nixlore.dev>
References: <42162@nixpkgs.nixlore.dev> <42162.rc196084031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42162#discussion_r196088891
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    postPatch = ''
> +      mkdir -p out/wakatime-master
> +
> +      cp -rt out/wakatime-master --no-preserve=all ${commandLineInterface}/*
> +    '';
> +
> +    meta = with stdenv.lib; {

Did it, just added below
