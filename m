From: "a1rwulf" <a1rwulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi dont react to xbox controller after update to 17.03
Date: Fri, 06 Oct 2017 05:54:58 +0000
Message-ID: <25490.c334665136@nixpkgs.nixlore.dev>
In-Reply-To: <25490@nixpkgs.nixlore.dev>
References: <25490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25490#issuecomment-334665136
X-GitHub-Login: a1rwulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/19879836d10f64a10658d1e2a84fc54b090e2087/pkgs/applications/video/kodi/plugins.nix#L152

For kodi krypton this should look like:
```
joystick = mkKodiABIPlugin rec {
    namespace = "peripheral.joystick";
    version = "1.3.2";
    plugin = namespace;

    src = fetchFromGitHub {
      owner = "kodi-game";
      repo = namespace;
      rev = "b464260082cc1c6edeb41b70af00da7ce8c9844c";
      sha256 = "<new sha>";
    };

    meta = with stdenv.lib; {
      description = "Binary addon for raw joystick input.";
      platforms = platforms.all;
      maintainers = with maintainers; [ edwtjo ];
    };

    extraBuildInputs = [ libusb pcre-cpp ];
  };
```
In short, you need to update to the correct version that's compatible with kodi krypton.
