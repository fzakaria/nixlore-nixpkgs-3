From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Wed, 28 Apr 2021 09:13:16 +0000
Message-ID: <87054.rc621978081@nixpkgs.nixlore.dev>
In-Reply-To: <87054.rc620770517@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.rc620770517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r621978081
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
> @@ -0,0 +1,67 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Plugin-based theme designer GUI for desktop/console environments";
> +    inherit (src.meta) homepage;
> +    license = licenses.gpl3;

gpl3Only
