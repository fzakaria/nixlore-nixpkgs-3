From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pb cli and capture initialization
Date: Sun, 20 Jan 2019 17:30:48 +0000
Message-ID: <54349.rc249288274@nixpkgs.nixlore.dev>
In-Reply-To: <54349.rc249287257@nixpkgs.nixlore.dev>
References: <54349@nixpkgs.nixlore.dev> <54349.rc249287257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54349#discussion_r249288274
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

For sure we can, but they have a license saying they're unfree... but unlicensed is much less clear about rights, right?
