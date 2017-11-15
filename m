From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv enhancement: option to package source into ./src
Date: Wed, 15 Nov 2017 07:03:24 +0000
Message-ID: <31689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31689
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if stdenv had an option to copy "src" into $out/src, analogous to the FHS /usr/src, and then also build from that directory so that the ELF debugging information will point to that location.  This would allow the creation of portable debuggable derivations that will show the source code in gdb without any extra work on the part of the user.

This can be achieved manually, although it is a little cumbersome to write, since there isn't a way to manually invoke stdenv's default source root finding algorithm.
<pre>
setSourceRoot =
  ''
    mkdir -p $out
    for i in *;
    do
        if [ -d "$i" ]; then
            case $dirsBefore in
                *\ $i\ *)

                ;;
                *)
                    if [ -n "$sourceRoot" ]; then
                        echo "unpacker produced multiple directories";
                        exit 1;
                    fi;
                    sourceRoot="$i"
                ;;
            esac;
        fi;
    done;
    cp -rpT $sourceRoot $out/src
    sourceRoot=$out/src
  '';
postInstall =
  ''make clean'';
dontStrip = debug;
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31689
