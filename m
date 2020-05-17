From: "jtheoof" <jtheoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sun, 17 May 2020 16:56:37 +0000
Message-ID: <81116.rc426282193@nixpkgs.nixlore.dev>
In-Reply-To: <81116.rc396097667@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.rc396097667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r426282193
X-GitHub-Login: jtheoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swappy/default.nix b/pkgs/applications/misc/swappy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jtheoof";
> +    repo = "swappy";
> +    rev = "b5cc433d75d77759cef139e0e232bde79196f886";
> +    sha256 = "08r9hmhzzb5ac4g6zwm7w05n99v0hl2h0w4d8i694hg4pyjxb95y";
> +  };
> +
> +  buildInputs = [ meson ninja pkgconfig cmake scdoc gio-sharp libnotify gtk pango cairo wayland];

It's part of `glib2` on Arch. Somehow it compiles fine on Arch without specifying the lib explicitly. I just pushed a fix in the `meson` build file.
