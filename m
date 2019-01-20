From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pb cli and capture initialization
Date: Sun, 20 Jan 2019 19:48:58 +0000
Message-ID: <54349.rc249292886@nixpkgs.nixlore.dev>
In-Reply-To: <54349.rc249292830@nixpkgs.nixlore.dev>
References: <54349@nixpkgs.nixlore.dev> <54349.rc249292830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54349#discussion_r249292886
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/capture/default.nix b/pkgs/tools/misc/capture/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +  install -Dm755 src/capture.sh $out/bin/capture
> +
> +  patchShebangs $out/bin/capture
> +  wrapProgram $out/bin/capture \
> +    --prefix PATH : '${stdenv.lib.makeBinPath [ slop ffmpeg ]}'
> +  '';

Let's do the patching and wrapping before the `install` call, ideally within the `buildPhase`.
