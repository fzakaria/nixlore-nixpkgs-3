From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Mon, 23 Mar 2020 11:11:21 +0000
Message-ID: <81116.rc396373109@nixpkgs.nixlore.dev>
In-Reply-To: <81116.rc396097667@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.rc396097667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r396373109
X-GitHub-Login: matthiasbeyer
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

I get errors without it, e.g.:
```
../src/pixbuf.c:3:10: fatal error: gio/gunixoutputstream.h: No such file or directory
    3 | #include <gio/gunixoutputstream.h>
```
