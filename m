From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 23:17:32 +0000
Message-ID: <60327.rc279171397@nixpkgs.nixlore.dev>
In-Reply-To: <60327.rc279170147@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev> <60327.rc279170147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#discussion_r279171397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -22,12 +23,13 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ stdenv.lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> -         CoreFoundation Security
> -    ])
> +  buildInputs = [ libsecret ]
> +    ++ (if withQt5 then [ qtbase qttools ] else [ qt4 ]
> +        ++ stdenv.lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> +             CoreFoundation Security
> +    ]))

I actually did not change the grouping. But yeah, it is wrong:

https://github.com/frankosterfeld/qtkeychain/blob/e7118623a44485c173cc43e7386725c8cfec0842/CMakeLists.txt#L136-L148
