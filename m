From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: 2.53.0 -> 3.6.0
Date: Wed, 11 Oct 2017 07:28:22 +0000
Message-ID: <30186.rc143930029@nixpkgs.nixlore.dev>
In-Reply-To: <30186.rc143438253@nixpkgs.nixlore.dev>
References: <30186@nixpkgs.nixlore.dev> <30186.rc143438253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30186#discussion_r143930029
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/selendroid/default.nix b/pkgs/development/tools/selenium/selendroid/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      makeWrapper ${jdk}/bin/java $out/bin/selendroid-selenium \
>        --add-flags "-Dfile.encoding=UTF-8" \
>        --add-flags "-cp \"$out/share/lib/selendroid/${name}.jar:${selenium-server-standalone}/share/lib/${selenium-server-standalone.name}/${selenium-server-standalone.name}.jar\"" \
> -      --add-flags "org.openqa.grid.selenium.GridLauncher"
> +      --add-flags "org.openqa.grid.selenium.GridLauncherV3"

Allright I tested it and it seems to startup fine with current `androidsdk` from nixpkgs. I didn't test to start an actual browser though, just startup and the status endpoint.
