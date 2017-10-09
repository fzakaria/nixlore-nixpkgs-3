From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: 2.53.0 -> 3.6.0
Date: Mon, 09 Oct 2017 13:18:13 +0000
Message-ID: <30186.rc143464547@nixpkgs.nixlore.dev>
In-Reply-To: <30186.rc143438253@nixpkgs.nixlore.dev>
References: <30186@nixpkgs.nixlore.dev> <30186.rc143438253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30186#discussion_r143464547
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

I also have never heard of selendroid before this pull request. I you can reach http://localhost:4444/wd/hub/status after starting this should be enough. I mainly want to make sure it can properly use the new selenium version.
