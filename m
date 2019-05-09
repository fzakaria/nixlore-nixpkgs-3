From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: volt
Date: Thu, 09 May 2019 06:11:47 +0000
Message-ID: <61178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61178
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

volt is a small client for Slack, among other services. I've been trying to patch it based on the instructions on the [wiki](https://nixos.wiki/wiki/Packaging/Binaries) and I got it to the point where I can see a window, but it doesn't seem to work correctly.

Here's how far I got:
```
{ stdenv, curl, glfw, freetype, fetchzip }:
stdenv.mkDerivation rec {
  pname = "volt";
  version = "0.80";

  src = fetchzip {
    url = "https://github.com/voltapp/volt/releases/download/${version}/volt_linux.zip";
    sha256 = "1kj7xb3lc48hca8jqf0c8ixr2wjaklgpkx679pah8iksdkqxz8pi";
    stripRoot = false;
  };

  buildPhase = ":";

  installPhase = ''
    mkdir -p $out/bin
    cp ./volt $out/bin/
  '';

  preFixup = let
    libPath = stdenv.lib.makeLibraryPath [ curl glfw freetype ];
  in ''
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${libPath}" \
      $out/bin/volt
  '';

  dontStrip = true;

  meta = with stdenv.lib; {
    homepage = https://volt-app.com/;
    description = "a 300 KB desktop client for Slack, Skype, Gmail, Twitter, Facebook and more";
    license = license.proprietary;
    platforms = platforms.linux;
    maintainers = [ mt-caret ];
  };
}
```

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61178
