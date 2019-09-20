From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: add darwin support, set myself as maintainer
Date: Fri, 20 Sep 2019 20:11:06 +0000
Message-ID: <68709.rc326785591@nixpkgs.nixlore.dev>
In-Reply-To: <68709.patch.8aa98cf8fbbb@nixpkgs.nixlore.dev>
References: <68709@nixpkgs.nixlore.dev> <68709.patch.8aa98cf8fbbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68709#discussion_r326785591
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/darwin/default.nix b/pkgs/development/compilers/dotnet/sdk/darwin/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      -change /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation \
> +        ${CoreFoundation}/Library/Frameworks/CoreFoundation.framework/CoreFoundation \
> +      -change /System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices \
> +        ${CoreServices}/Library/Frameworks/CoreServices.framework/CoreServices \
> +      -change /System/Library/Frameworks/Security.framework/Versions/A/Security \
> +        ${Security}/Library/Frameworks/Security.framework/Security \
> +      -change /System/Library/Frameworks/GSS.framework/Versions/A/GSS \
> +        ${GSS}/Library/Frameworks/GSS.framework/GSS {} \;

Frameworks and things like libc are impure on darwin so rewriting references doesn't really do anything. It's fine to keep the system references since this is a precompiled binary anyway.
