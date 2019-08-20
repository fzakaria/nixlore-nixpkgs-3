From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 20:16:07 +0000
Message-ID: <65480.rc315882677@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315803386@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315803386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315882677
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

Since the author chimed in (thanks @Martchus) I think we should stick to the well-supported variants, i.e. `qtdeclarative` and `webengine`. So in that case you'd just have:

```
{ qtdeclarative
, qtwebengine
, webViewSupport ? true # or whatever you deem good as a default
, jsSupport ? true
}:
```

And then add `qtdeclarative` and `qtwebengine` to `buildInputs` conditionally with `lib.optionals`.
