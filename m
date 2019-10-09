From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Abort Qt builds that do not use a supported deriver
Date: Wed, 09 Oct 2019 03:01:39 +0000
Message-ID: <70691.rc332812115@nixpkgs.nixlore.dev>
In-Reply-To: <70691.patch.16a0b054acf9@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev> <70691.patch.16a0b054acf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691#discussion_r332812115
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,3 +1,13 @@
> +if [ -z "$_qt_mkDerivation" ]
> +then
> +    cat >&2 <<EOF
> +Did not detect supported mkDerivation. Build aborted!
> +
> +Please refer to the Nixpkgs manual section 'Support for specific programming languages and frameworks/Qt'.

Not a blocker issue. Is there something we can do to improve the message in some way?

Linking to the manual page should be possible, even if not yet online (will be when 19.09 is released). All sections should already have stable IDs, it's a matter of placing it after `https://nixos.org/manual/nixpkgs/`.

Maybe add some keywords to help a forgetful person? Something like "tip: look for qt5.callPackage" or something like that.
