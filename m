From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 22:19:49 +0000
Message-ID: <60327.rc279170147@nixpkgs.nixlore.dev>
In-Reply-To: <60327.patch.48316aeec1d6@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev> <60327.patch.48316aeec1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#discussion_r279170147
X-GitHub-Login: Ma27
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

Unless I'm missing something, `CoreFoundation` and `Security` on a darwin build will only taken into account when using `qt4` for a build which is a behavioral change. Is this expected?
