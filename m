From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 02:09:52 +0000
Message-ID: <23812.rc105814093@nixpkgs.nixlore.dev>
In-Reply-To: <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105814093
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +     wrapQtProgram $out/Applications/cgview.app/Contents/MacOS/cgview
> +     wrapQtProgram $out/Applications/qcachegrind.app/Contents/MacOS/qcachegrind
> +     chmod -R +x $out/Applications/cgview.app
> +     chmod -R +x $out/Applications/qcachegrind.app
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "QCachegrind is a Qt GUI to visualize profiling data.";

Violates [convention](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
