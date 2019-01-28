From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Mon, 28 Jan 2019 00:02:44 +0000
Message-ID: <53848.rc251261047@nixpkgs.nixlore.dev>
In-Reply-To: <53848.rc251211916@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.rc251211916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r251261047
X-GitHub-Login: veprbl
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

Because other includes from it will break the build. IIRC the offender is `math.h`.
