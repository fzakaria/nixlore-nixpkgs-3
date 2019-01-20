From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pb cli and capture initialization
Date: Sun, 20 Jan 2019 16:57:29 +0000
Message-ID: <54349.rc249287257@nixpkgs.nixlore.dev>
In-Reply-To: <54349.patch.2fa2d55bed15@nixpkgs.nixlore.dev>
References: <54349@nixpkgs.nixlore.dev> <54349.patch.2fa2d55bed15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54349#discussion_r249287257
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/capture/default.nix b/pkgs/tools/misc/capture/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  wrapProgram $out/bin/capture \
> +    --prefix PATH : '${stdenv.lib.makeBinPath [ slop ffmpeg ]}'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A no bullshit screen capture tool";
> +    homepage = "https://github.com/buhman/capture";
> +    maintainers = [ maintainers.ar1a ];

Needs a license https://search.nix.gsc.io/?q=license%20%3D&i=nope&files=&repos= (same with the other package.)
