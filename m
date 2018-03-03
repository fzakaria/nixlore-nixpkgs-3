From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Darwin support
Date: Sat, 03 Mar 2018 17:26:55 +0000
Message-ID: <36162.rc172022863@nixpkgs.nixlore.dev>
In-Reply-To: <36162.rc171582664@nixpkgs.nixlore.dev>
References: <36162@nixpkgs.nixlore.dev> <36162.rc171582664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36162#discussion_r172022863
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -34,21 +36,37 @@ in stdenv.mkDerivation {
> [...]
> +      for so in $out/Applications/Wireshark.app/Contents/PlugIns/wireshark/*.so; do
> +        install_name_tool $so -change libwireshark.10.dylib $out/lib/libwireshark.10.dylib
> +        install_name_tool $so -change libwiretap.7.dylib $out/lib/libwiretap.7.dylib
> +        install_name_tool $so -change libwsutil.8.dylib $out/lib/libwsutil.8.dylib
> +      done
> +
> +      wrapProgram $out/Applications/Wireshark.app/Contents/MacOS/Wireshark \
> +        --set QT_PLUGIN_PATH ${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}

Do you have an example how that is done?

I browsed through different `QT_PLUGIN_PATH` styles. Some are the same as here, some use `--prefix` when adding to it. Some set it to be specific to the application in question.
