From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.7.3 -> 6.0, add Qt wrapping
Date: Sun, 23 Feb 2020 18:30:05 +0000
Message-ID: <70831.rc383027418@nixpkgs.nixlore.dev>
In-Reply-To: <70831.patch.ace4b7f76202@nixpkgs.nixlore.dev>
References: <70831@nixpkgs.nixlore.dev> <70831.patch.ace4b7f76202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70831#discussion_r383027418
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
> @@ -53,13 +54,15 @@ stdenv.mkDerivation rec {
>      makeWrapper ${python3.interpreter} $out/bin/leo \
>        --set PYTHONPATH "$PYTHONPATH:$out/share/leo-editor" \
>        --add-flags "-O $out/share/leo-editor/launchLeo.py"
> +
> +    wrapQtApp $out/bin/leo

Is it wrapped twice eventually? I'm not too familiar with these wrapping methods but if the answer is yes, then you may want to try out using either of them or perhaps the `makeWrapperArgs` array.
