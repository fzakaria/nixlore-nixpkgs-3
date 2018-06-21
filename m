From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init androidenv.buildGradleApp
Date: Thu, 21 Jun 2018 23:22:04 +0000
Message-ID: <41855.rc197304590@nixpkgs.nixlore.dev>
In-Reply-To: <41855.rc197253183@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev> <41855.rc197253183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855#discussion_r197304590
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
> @@ -0,0 +1,105 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv ${buildDirectory}/build/outputs/apk/*.apk $out
> +
> +    mkdir -p $out/nix-support
> +    echo "file binary-dist \"$(echo $out/*.apk)\"" > $out/nix-support/hydra-build-products

I don't know either. @ElvishJerricco might.
