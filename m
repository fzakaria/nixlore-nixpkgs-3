From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sat, 09 Mar 2019 11:30:10 +0000
Message-ID: <57033.rc263995952@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc263995796@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc263995796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r263995952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    requests
> +    pkgs.vorbis-tools
> +    pkgs.sox
> +    pkgs.flac
> +    pkgs.faac
> +    pkgs.lame
> +    pkgs.ffmpeg
> +    pkgs.nodejs

Actually no need to patch. We can just use `makeWrapper` to add these packages to `$PATH`.
