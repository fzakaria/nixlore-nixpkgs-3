From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium-server-standalone: restore htmlunit-driver support
Date: Sat, 14 Jan 2017 00:18:45 +0000
Message-ID: <21868.rc96099015@nixpkgs.nixlore.dev>
In-Reply-To: <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
References: <21868@nixpkgs.nixlore.dev> <21868.patch.f0c230c2c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21868#discussion_r96099015
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/htmlunit-driver/default.nix b/pkgs/development/tools/selenium/htmlunit-driver/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp $src $out/share/lib/${name}/${name}.jar
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/SeleniumHQ/htmlunit-driver;
> +    description = "A WebDriver server for running Selenium tests on the HtmlUnit headless browser";
> +    platforms = platforms.all;
> +    license = licenses.asl20;

it probably make sense to reuse the maintainer of selenium here.
