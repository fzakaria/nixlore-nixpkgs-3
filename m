From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: use wrapGAppsHook
Date: Tue, 25 Jun 2019 09:28:06 +0000
Message-ID: <63761.rc297092642@nixpkgs.nixlore.dev>
In-Reply-To: <63761.rc297033973@nixpkgs.nixlore.dev>
References: <63761@nixpkgs.nixlore.dev> <63761.rc297033973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63761#discussion_r297092642
X-GitHub-Login: contrun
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

I don't really understand what happens under the hood. Can you please elaborate on which build inputs can be removed? Feel free to open a new PR. I will close this one in that case.
