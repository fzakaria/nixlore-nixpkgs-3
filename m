From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: 2.53.0 -> 3.6.0
Date: Mon, 09 Oct 2017 11:05:55 +0000
Message-ID: <30186.rc143438253@nixpkgs.nixlore.dev>
In-Reply-To: <30186.patch.173d8db077ad@nixpkgs.nixlore.dev>
References: <30186@nixpkgs.nixlore.dev> <30186.patch.173d8db077ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30186#discussion_r143438253
X-GitHub-Login: Mic92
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

I also suspect it needs to be updated: http://selendroid.io/ (websites states it is compatible with v3, but probably only in the latest version).
It would be great if you could do some basic testing (see if it can connect to the selenium server)
