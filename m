From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Thu, 02 Apr 2020 16:41:50 +0000
Message-ID: <57901.rc402455638@nixpkgs.nixlore.dev>
In-Reply-To: <57901.rc399838075@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.rc399838075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r402455638
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    patchShebangs src/
> +  '';
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    make check

Yes, it does say so [in the docs](https://nixos.org/nixpkgs/manual/#ssec-check-phase), but when I leave it out, the tests do not run.
