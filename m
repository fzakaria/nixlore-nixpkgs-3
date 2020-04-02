From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Thu, 02 Apr 2020 07:39:57 +0000
Message-ID: <82308.rc402110979@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc401949576@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc401949576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r402110979
X-GitHub-Login: puzzlewolf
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

Right, it doesn't install `Surge-Headless`. Sorry, I wrote a comment for that, but it looks like I forgot to add it :/

Here goes: When I run `Surge-Headless`, I get
```
$ ./Surge-Headless
surge-headless is our regtest engine for the synth engine excluding the UI
```
and a bunch of errors. Is there a reason to include it in the release? My feeling is it could be run in a `checkPhase`, to see if the build went well, but I couln't make that work :)
