From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: 2.53.0 -> 3.6.0
Date: Sun, 08 Oct 2017 11:53:11 +0000
Message-ID: <30186.rc143352622@nixpkgs.nixlore.dev>
In-Reply-To: <30186.patch.173d8db077ad@nixpkgs.nixlore.dev>
References: <30186@nixpkgs.nixlore.dev> <30186.patch.173d8db077ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30186#discussion_r143352622
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/server/default.nix b/pkgs/development/tools/selenium/server/default.nix
> @@ -25,9 +27,9 @@ in stdenv.mkDerivation rec {
>      mkdir -p $out/share/lib/${name}
>      cp $src $out/share/lib/${name}/${name}.jar
>      makeWrapper ${jre}/bin/java $out/bin/selenium-server \
> -      --add-flags "-cp ${htmlunit-driver}/share/lib/${htmlunit-driver.name}/${htmlunit-driver.name}.jar:$out/share/lib/${name}/${name}.jar" \
> +      --add-flags "-cp $out/share/lib/${name}/${name}.jar:${htmlunit-driver}/share/lib/${htmlunit-driver.name}/${htmlunit-driver.name}.jar" \
>        --add-flags ${optionalString chromeSupport "-Dwebdriver.chrome.driver=${chromedriver}/bin/chromedriver"} \
> -      --add-flags "org.openqa.grid.selenium.GridLauncher"
> +      --add-flags "org.openqa.grid.selenium.GridLauncherV3"

it looks like `pkgs/development/tools/selenium/selendroid/default.nix` needs also the new `GridLauncherV3` argument.
