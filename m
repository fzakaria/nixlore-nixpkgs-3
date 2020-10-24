From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sat, 24 Oct 2020 06:30:32 +0000
Message-ID: <80936.c715787215@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-715787215
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem, but not with just Kitty. Picom, among others is problematic too. The output of `nix run nixpkgs.glxinfo -c glxinfo | grep OpenGL` has only one change between the working and broken configurations:
> 
> ```diff
> -OpenGL version string: 4.6 (Compatibility Profile) Mesa 20.1.7
> +OpenGL version string: 4.6 (Compatibility Profile) Mesa 20.1.9
> ```

I am experiencing the same issues, and it's also just this diff. It's preventing me from upgrading my system at the moment. I might try installing it with `nix-env` instead of with `home-manager`, maybe that helps. But it's generally undesirable.
