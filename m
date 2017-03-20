From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Mon, 20 Mar 2017 09:42:37 +0000
Message-ID: <23812.rc106860430@nixpkgs.nixlore.dev>
In-Reply-To: <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r106860430
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '' + stdenv.lib.optionalString (stdenv.isDarwin) ''
> +     cp -p cgview/cgview.app/Contents/MacOS/cgview $out/bin/cgview
> +     wrapQtProgram $out/bin/cgview
> +
> +     mkdir -p $out/Applications
> +     cp -rp qcachegrind/qcachegrind.app $out/Applications
> +     wrapQtProgram $out/Applications/qcachegrind.app/Contents/MacOS/qcachegrind
> +     chmod -R +x $out/Applications/qcachegrind.app

This `chmod` is not needed.

You did not include [installation](https://github.com/orivej/nixpkgs/blob/6c1fc0654ba95c30c8ea2bcc4c6f1da38922d138/pkgs/development/tools/analysis/qcachegrind/default.nix#L29-L35) of Linux desktop files.
