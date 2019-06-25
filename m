From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: use wrapGAppsHook
Date: Tue, 25 Jun 2019 07:02:26 +0000
Message-ID: <63761.rc297033973@nixpkgs.nixlore.dev>
In-Reply-To: <63761.patch.5fff5efea23e@nixpkgs.nixlore.dev>
References: <63761@nixpkgs.nixlore.dev> <63761.patch.5fff5efea23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63761#discussion_r297033973
X-GitHub-Login: Mic92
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

This could be reduced to just one wrapper by setting both `$PATH` and `gappsWrapperArgs` at the same time: https://github.com/NixOS/nixpkgs/pull/55057/files#diff-2eae46082af88960c0456c899221863aR63
