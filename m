From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Thu, 02 Apr 2020 17:16:12 +0000
Message-ID: <82308.rc402477333@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc401949576@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc401949576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r402477333
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    patchShebangs build-linux.sh
> +    substituteInPlace src/common/SurgeStorage.cpp --replace "/usr/share/Surge" "$out/share/surge"
> +    cat src/common/SurgeStorage.cpp
> +  '';
> +
> +  buildPhase = ''
> +      ./build-linux.sh build
> +    '';

Right so that makes perfect sense. Basically you need to make the test-data available wherever you run it. So either (1) symlink or copy the test-data directory to where you run it or (2) push an upstream change to the tests where you allow an environment variable to repoint that directory (which I would happily merge) or (3) don’t run the tests at install. I like 1 or 2, but can also understand 3. the tests are relatively new (I started writing them after 1.6.4 when we just kept hitting irritating tuning and dsp bugs) so only our automatic builds run them at this time; KX and the various arches do not.

Best
