From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Thu, 30 Jul 2020 21:16:50 +0000
Message-ID: <81116.rc463276218@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r463276218
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swappy/default.nix b/pkgs/applications/misc/swappy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/jtheoof/swappy";
> +    description = "A Wayland native snapshot editing tool, inspired by Snappy on macOS ";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
> +    platforms = with stdenv.lib.platforms; linux;

personal preference:
```suggestion
  meta = stdenv.lib; {
    homepage = "https://github.com/jtheoof/swappy";
    description = "A Wayland native snapshot editing tool, inspired by Snappy on macOS ";
    license = licenses.mit;
    maintainers = [ maintainers.matthiasbeyer ];
    platforms = with platforms; linux;
```
