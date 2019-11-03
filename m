From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `signal-cli daemon` not supported
Date: Sun, 03 Nov 2019 19:29:19 +0000
Message-ID: <72737.c549170143@nixpkgs.nixlore.dev>
In-Reply-To: <72737@nixpkgs.nixlore.dev>
References: <72737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72737#issuecomment-549170143
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [upstream documentation](https://github.com/AsamK/signal-cli/wiki/Setup-on-fedora-26-with-dbus), the fix for Fedora is to inject `libmatthew_java`.

The following attempt is thanks to @Kiwi:
```nix
signal-cli = pkgs.stdenv.mkDerivation rec {
  pname = "signal-cli";
  version = "0.6.2";

  # Building from source would be preferred, but is much more involved.
  src = pkgs.fetchurl {
    url =
      "https://github.com/AsamK/signal-cli/releases/download/v${version}/signal-cli-${version}.tar.gz";
    sha256 = "050nizf7v10jlrwr8f4awzi2368qr01pzpvl2qkrwhdk25r505yr";
  };

  buildInputs = with pkgs; [ makeWrapper libmatthew_java dbus dbus_java ];
  nativeBuildInputs = with pkgs; [ makeWrapper libmatthew_java dbus dbus_java ];

  installPhase = ''
    mkdir -p $out/bin
    cp -r lib $out/lib
    cp bin/signal-cli $out/bin/signal-cli
    makeWrapper "${pkgs.jre_headless}/bin/java" $out/bin/signal-cli \
       --prefix JAVA_LIBRARY_PATH : "${
      pkgs.stdenv.lib.makeLibraryPath [ pkgs.libmatthew_java ]
       }" \
      --set JAVA_HOME "${pkgs.jre_headless}" \
      --add-flags "-classpath '$out/lib/*:${pkgs.libmatthew_java}/lib/jni/*'" \
      --add-flags "-Djava.library.path=${pkgs.libmatthew_java}/lib/jni/*:${pkgs.dbus_java}/share/java/dbus:$out/lib" \
      --add-flags "org.asamk.signal.Main"
  '';

  installCheckPhase = ''
    export PATH=$PATH:$out/bin
    # --help returns non-0 exit code even when working
    signal-cli --version
  '';

  meta = with pkgs.lib; {
    homepage = "https://github.com/AsamK/signal-cli";
    description =
      "Command-line and dbus interface for communicating with the Signal messaging service";
    license = licenses.gpl3;
    maintainers = with maintainers; [ ivan ];
    platforms = platforms.all;
  };
};
```

As you can see, this derivation puts `pkgs.libmatthew_java` on `-Djava.library.path`. Unfortunately this does not fix the issue. I'm stuck at this point; I'm hoping that someone knows something about what's going wrong here.
