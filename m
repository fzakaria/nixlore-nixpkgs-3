From: "omidmnz" <omidmnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Wed, 21 Oct 2020 08:32:44 +0000
Message-ID: <80936.c713404436@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-713404436
X-GitHub-Login: omidmnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, but not with just Kitty. Picom, among others is problematic too. The output of `nix run nixpkgs.glxinfo -c glxinfo | grep OpenGL` has only one change between the working and broken configurations:
```diff
-OpenGL version string: 4.6 (Compatibility Profile) Mesa 20.1.7
+OpenGL version string: 4.6 (Compatibility Profile) Mesa 20.1.9
```
