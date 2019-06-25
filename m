From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: use wrapGAppsHook
Date: Tue, 25 Jun 2019 14:05:15 +0000
Message-ID: <63761.rc297205970@nixpkgs.nixlore.dev>
In-Reply-To: <63761.rc297033973@nixpkgs.nixlore.dev>
References: <63761@nixpkgs.nixlore.dev> <63761.rc297033973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63761#discussion_r297205970
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -14,7 +14,7 @@ in stdenv.mkDerivation rec {
>    # don't remove runtime deps
>    dontPatchELF = true;
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper dpkg ];
> +  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook dpkg ];

`wrapGAppsHook` automatically creates a wrapper using [`wrapProgram`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L55) and because we already use it in `postFixup` we get two wrappers.

So we don't need to remove it as an input but set `dontWrapGApps = true;` so we can wrap manually in `postFixup`.
Adding `"''${gappsWrapperArgs[@]}"` to the `wrapProgram` below should do the manual part as @Mic92 mentioned there.
