From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pb cli and capture initialization
Date: Sun, 20 Jan 2019 17:06:05 +0000
Message-ID: <54349.rc249287557@nixpkgs.nixlore.dev>
In-Reply-To: <54349.rc249287257@nixpkgs.nixlore.dev>
References: <54349@nixpkgs.nixlore.dev> <54349.rc249287257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54349#discussion_r249287557
X-GitHub-Login: ar1a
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

neither packages have licenses, and as far as i could tell the default license is unfree - which would be accurate here i think.
