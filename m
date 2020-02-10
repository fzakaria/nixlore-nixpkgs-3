From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Mon, 10 Feb 2020 19:53:26 +0000
Message-ID: <79171.rc377281706@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r377281706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      (substituteAll {
>        src = ./fix-test-paths.patch;
> -      inherit coreutils gettext glibcLocales;
> +      inherit coreutils gettext-tools glibcLocales;

```suggestion
      inherit coreutils glibcLocales;
      gettext = gettext-tools;
```
