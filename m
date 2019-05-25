From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Sat, 25 May 2019 13:52:57 +0000
Message-ID: <61703.rc287563534@nixpkgs.nixlore.dev>
In-Reply-To: <61703.rc287421275@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev> <61703.rc287421275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#discussion_r287563534
X-GitHub-Login: infinisil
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

Unfortunately I don't think it's written down anywhere, but it makes sense to drop the /usr thing because we don't have a user/system separation anyways. I have no idea what kind of grep you're using though, but my ripgrep shows this just for $out/share: https://paste.infinisil.com/AzM8Qd7GaI.txt, it's very much a thing used throughout in nixpkgs, and NixOS also uses `/share/*` in `pathsToLink`.
