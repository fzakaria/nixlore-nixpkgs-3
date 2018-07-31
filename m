From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 14:16:33 +0000
Message-ID: <44249.rc206545893@nixpkgs.nixlore.dev>
In-Reply-To: <44249.rc206524338@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev> <44249.rc206524338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#discussion_r206545893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    echo -n > server/meson.build
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/scrcpy"
> +    ln -s "${prebuilt_server}" "$out/share/scrcpy/scrcpy-server.jar"
> +
> +    wrapProgram "$out/bin/scrcpy" --prefix PATH : "${androidsdk}/bin"

I think `adb` was used if I remember correctly.
