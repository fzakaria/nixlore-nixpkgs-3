From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Sat, 26 Jan 2019 21:22:08 +0000
Message-ID: <53848.rc251213154@nixpkgs.nixlore.dev>
In-Reply-To: <53848.patch.56dcf6e1f6bd@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.patch.56dcf6e1f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r251213154
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -100,12 +114,32 @@ print('sdk_platform_path=""')
> [...]
> +
> +      #
> +      # Prevent errors like
> +      # /nix/store/xxx-apple-framework-CoreData/Library/Frameworks/CoreData.framework/Headers/NSEntityDescription.h:51:7:
> +      # error: pointer to non-const type 'id' with no explicit ownership
> +      #     id** _kvcPropertyAccessors;
> +      #
> +      # TODO remove when new Apple SDK is in

Isn't whether ARC is used a property of a codebase, rather than of an SDK version?
