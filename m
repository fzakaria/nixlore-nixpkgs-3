From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mkclean: init at 0.8.10
Date: Sun, 12 May 2019 20:29:41 +0000
Message-ID: <61109.rc283153145@nixpkgs.nixlore.dev>
In-Reply-To: <61109.patch.bcf52861a17a@nixpkgs.nixlore.dev>
References: <61109@nixpkgs.nixlore.dev> <61109.patch.bcf52861a17a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61109#discussion_r283153145
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkclean/default.nix b/pkgs/applications/video/mkclean/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/{bin,lib}
> +    mv release/gcc_linux_*/*.* $out/lib
> +    mv release/gcc_linux_*/* $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "mkclean is a command line tool to clean and optimize Matroska (.mkv / .mka / .mks / .mk3d) and WebM (.webm / .weba) files that have already been muxed.";
> +    homepage = https://www.matroska.org;

https://github.com/NixOS/rfcs/pull/45 we will probably deprecate the unqoted url syntax
