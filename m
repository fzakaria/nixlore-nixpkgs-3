From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexibee: 2019.3.0.3 -> 2019.3.0.7 and adding the server binary
Date: Sun, 03 Nov 2019 10:55:32 +0000
Message-ID: <72428.rc341845685@nixpkgs.nixlore.dev>
In-Reply-To: <72428.patch.0534e9c4b3f1@nixpkgs.nixlore.dev>
References: <72428@nixpkgs.nixlore.dev> <72428.patch.0534e9c4b3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72428#discussion_r341845685
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/flexibee/default.nix b/pkgs/applications/office/flexibee/default.nix
> @@ -11,16 +11,25 @@ stdenv.mkDerivation rec {
> [...]
> +
> +
>    installPhase = ''
>      runHook preInstall
>      cp -R usr/share/flexibee/ $out/
>      install -Dm755 usr/bin/flexibee $out/bin/flexibee
> +    install -Dm755 usr/sbin/flexibee-server $out/bin/flexibee-server
>      wrapProgram  $out/bin/flexibee --set JAVA_HOME "${jre}"

extra space after `wrapProgram`
