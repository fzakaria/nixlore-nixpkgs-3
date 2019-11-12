From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Tue, 12 Nov 2019 20:35:00 +0000
Message-ID: <60182.rc345430239@nixpkgs.nixlore.dev>
In-Reply-To: <60182.rc344599035@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.rc344599035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r345430239
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip-search/default.nix b/pkgs/tools/text/grip-search/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sed -i -e 's/"CUSTOM-BUILD"/${version}/' src/general/config.h
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast, indexed regexp search over large file trees";
> +    homepage = "https://github.com/sc0ty/grip";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux ++ platforms.windows;

What can I say. I do not have MacOS so I am unable to test it there...
