From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 19:27:38 +0000
Message-ID: <65480.rc315864055@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315803386@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315803386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315864055
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub
> +, qtbase, extra-cmake-modules, cpp-utilities, qtutilities
> +, cmake, kio, plasma-framework, qttools
> +, webviewProvider ? null

Yes, you can check if they are `null`, but that's not a good way to do it. `callPackage` could "accidentally" pass a non-null value and enable a feature the user doesn't want enabled.

You could for example have

```
{ webviewPackage ? packageA
, enableWebview ? true
, ...
}:
```

Or alternatively default to `null` but add
```
assert enableWebview -> webviewPackage != null
```

If the differences between the webview implementations aren't important, it may also be reasonable to just choose one and not offer the choice.
