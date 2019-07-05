From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:12:03 +0000
Message-ID: <64319.rc300776508@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300716206@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300716206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300776508
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,64 @@
> [...]
> +    wrapProgram $out/bin/cling --add-flags "-idirafter ${glibc.dev}/include"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://root.cern.ch/cling;
> +    description = "An interactive C++ interpreter, built on the top of LLVM and Clang libraries";
> +    platforms = platforms.unix;
> +    license = licenses.ncsa;

It's what I gather from LICENSES.txt. cling is ncsa and lgpl21, llvm is ncsa and various bsd and clang is ncsa
