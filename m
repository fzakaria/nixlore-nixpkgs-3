From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Mon, 28 Jan 2019 01:36:35 +0000
Message-ID: <53848.rc251265529@nixpkgs.nixlore.dev>
In-Reply-To: <53848.rc251211916@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.rc251211916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r251265529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -173,8 +210,28 @@ EOF
> [...]
>    ]);
>  
> +  buildInputs = optionals stdenv.isDarwin (with darwin; [
> +    cups
> +
> +    # For sandbox.h include
> +    (runCommand "MacOS_SDK_sandbox.h" {} ''
> +      install -Dm444 "${lib.getDev darwin.apple_sdk.sdk}"/include/sandbox.h "$out"/include/sandbox.h

Oh I see, makes sense then
