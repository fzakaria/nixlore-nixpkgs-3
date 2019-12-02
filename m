From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Mon, 02 Dec 2019 09:11:54 +0000
Message-ID: <65391.c560303524@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#issuecomment-560303524
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(mkDerivation rec{
                pname = "unity-hub";
                version = "master";
                src = fetchurl {
                  url = "https://public-cdn.cloud.unity3d.com/hub/prod/UnityHub.AppImage";
                  sha256 = "1ckgva0bywi4wg480qfqgm69nic0v99hsgdk47mfzc26sqzzwkaz";
                };
                dontUnpack = true;
                dontBuild = true;
                 installPhase = ''
                   mkdir -p $out/bin
                   mkdir -p $out/share
                   cp $src $out/share/UnityHub.AppImage
                   cat << EOF > "$out/bin/unityhub"
                   #!${runtimeShell}
                   ${appimage-run}/bin/appimage-run $out/share/UnityHub.AppImage
                   EOF
                   chmod +x $out/bin/unityhub $out/share/UnityHub.AppImage
                 '';
              })

-------------------------------
can't execute (AppImage) and stop.
