From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Mon, 20 Mar 2017 09:58:23 +0000
Message-ID: <23812.rc106863206@nixpkgs.nixlore.dev>
In-Reply-To: <23812.rc106860430@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.rc106860430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r106863206
X-GitHub-Login: periklis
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

Ok, as asked above. What is the preferred way, provide the binary only under `$out/bin` or a `qcachegrind.desktop` file?
