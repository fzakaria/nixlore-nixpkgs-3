From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: init at 0.5
Date: Fri, 05 Jul 2019 16:39:58 +0000
Message-ID: <64320.rc300744471@nixpkgs.nixlore.dev>
In-Reply-To: <64320.rc300520512@nixpkgs.nixlore.dev>
References: <64320@nixpkgs.nixlore.dev> <64320.rc300520512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64320#discussion_r300744471
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple terminal UI for both docker and docker-compose";
> +    homepage = https://github.com/jesseduffield/lazydocker;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ das-g ];
> +    platforms = platforms.linux ++ platforms.darwin;

`platforms` is already set to `platforms.all` by `buildGoModule`

https://github.com/NixOS/nixpkgs/blob/c7276b2b3d05e5191a9b5b7236d63edf49204f79/pkgs/development/go-modules/generic/default.nix#L196
