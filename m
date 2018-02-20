From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 00:38:37 +0000
Message-ID: <34687.rc169195616@nixpkgs.nixlore.dev>
In-Reply-To: <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r169195616
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      mkdir -p $out
> +      $shell libinput-gestures-setup -d "$out" install
> +      mv "$out/usr/bin" "$out/bin-unwrapped"
> +      mv "$out/usr/share" "$out/share"
> +      rmdir "$out/usr"
> +      mkdir "$out/bin"
> +      substituteInPlace "$out/share/applications/libinput-gestures.desktop" --replace "/usr" "$out"
> +      chmod +x "$out/share/applications/libinput-gestures.desktop"

.desktop files without a shebang shouldn't be executable.
