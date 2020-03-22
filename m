From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sun, 22 Mar 2020 14:07:42 +0000
Message-ID: <81116.rc396097667@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r396097667
X-GitHub-Login: doronbehar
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

So upstream [said](https://github.com/jtheoof/swappy/issues/11#issuecomment-591671337): 

> gio-sharp does not exist in Arch.

Are you sure `gio-sharp` is absolutely needed? How come he hasn't said so?
