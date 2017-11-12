From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Sun, 12 Nov 2017 22:18:05 +0000
Message-ID: <16727.c343772779@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-343772779
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mekeor yeah, it won't work with `javac` like this, the only reason that package I linked could find it is becuase of this patch: https://github.com/eqyiel/nixos-config/blob/7f061191e906102588ff4d537f0b33e0c30d45eb/pkgs/cryptomator/default.nix#L26-L55

AFAICT, the proper thing to do is overlay the result of building OpenJFX over an OpenJDK installation, which should be possible by overriding the OpenJDK derivation to copy the files into the right place: https://wiki.openjdk.java.net/display/OpenJFX/Building+OpenJFX#BuildingOpenJFX-Overlay-JDK8

I might take another look at this next weekend if no one has gotten around to it before then.
