From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Sat, 25 May 2019 09:23:02 +0000
Message-ID: <61703.rc287556935@nixpkgs.nixlore.dev>
In-Reply-To: <61703.rc287421275@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev> <61703.rc287421275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#discussion_r287556935
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tridactyl-native/default.nix b/pkgs/tools/networking/tridactyl-native/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = ''
> +    sed -i -e "s|REPLACE_ME_WITH_SED|$out/native_main.py|" "tridactyl.json"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
> +    cp tridactyl.json "$out/lib/mozilla/native-messaging-hosts/"
> +    cp native_main.py "$out/"

Right, totally missed that. There are no dependencies, so `patchShebang` should work just fine. I went with `patchPythonPrograms` anyways, just in case.

I don't think it belongs in `/bin`, since it is not a program a user should ever execute themselves (so it shouldn't be in `PATH`). The upstream installer script puts it in `~/.local/share`, so I've moved it to `/usr/share` instead.

Thanks for reviewing!
