From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 19:23:16 +0000
Message-ID: <85744.rc415126721@nixpkgs.nixlore.dev>
In-Reply-To: <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.patch.b7e45f7bf1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415126721
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.unix;

One thing I would suggest is to make it so this derivation can be installed alongside the other dosbox derivation. Right now they conflict on `bin/dosbox`. You could move it to `bin/dosbox-staging`, patch as needed, and then symlink `dosbox` in.

To let dosbox override the symlink:
```suggestion
    platforms = platforms.unix;
    priority = 10;
```
