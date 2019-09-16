From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Mon, 16 Sep 2019 19:39:20 +0000
Message-ID: <65507.rc324850645@nixpkgs.nixlore.dev>
In-Reply-To: <65507.patch.e886512282c2@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev> <65507.patch.e886512282c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507#discussion_r324850645
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/blobmoji/default.nix b/pkgs/data/fonts/blobmoji/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +    sed -i 's,^PNGQUANT :=.*,PNGQUANT := ${pngquant}/bin/pngquant,' Makefile
> +    patchShebangs flag_glyph_name.py
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/noto
> +    cp NotoColorEmoji.ttf fonts/Blobmoji.ttf $out/share/fonts/noto

Should it be copying `NotoColorEmoji.ttf` to the output? Both files have the font name "Blobmoji"

```
[nix-shell:~/tmp/nixpkgs/nixpkgs]$ ls -lh result/share/fonts/noto/
total 16M
-r--r--r-- 1 root root 8.0M Dec 31  1969 Blobmoji.ttf
-r--r--r-- 1 root root 7.4M Dec 31  1969 NotoColorEmoji.ttf
```

I am concerned in two things

 * `NotoColorEmoji.ttf` clashing with noto color emoji.
 * Both font files fighting for the Blobmoji font name.

It seems that [releases only include Blobmoji.ttf](https://github.com/C1710/blobmoji/releases). That file being bigger also makes me think the NotoColorEmoji is a transient build artifact. Though, I wasn't able to figure it quickly.
