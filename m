From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 02:00:13 +0000
Message-ID: <23812.rc105813372@nixpkgs.nixlore.dev>
In-Reply-To: <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105813372
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''
> +     mkdir -p $out/bin
> +     cp -r converters/dprof2calltree $out/bin/dprof2calltree
> +     cp -r converters/hotshot2calltree.cmake $out/bin/hotshot2calltree
> +     cp -r converters/memprof2calltree $out/bin/memprof2calltree
> +     cp -r converters/op2calltree $out/bin/op2calltree
> +     cp -r converters/pprof2calltree $out/bin/pprof2calltree
> +     chmod -R +x $out/bin/

To include converters, you should list their dependencies in [build inputs](https://github.com/NixOS/nixpkgs/blob/18684a4892bc202590a51a8bee251dc1b4fcf3b7/pkgs/applications/kde/kcachegrind.nix#L15) so that fixup phase fixes their shebangs. (Users may disable them with e.g. `qcachegrind.override { php = null; }`.)
