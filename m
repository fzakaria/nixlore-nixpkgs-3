From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 18:11:01 +0000
Message-ID: <64319.rc300764355@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300716206@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300716206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300764355
X-GitHub-Login: thomasjm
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

@veprbl do some of these licenses correspond to different pieces of Cling? Maybe it would be helpful to write a comment about which is which. It looks to me like both LLVM and Clang are under `licenses.ncsa`
