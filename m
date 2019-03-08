From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xteddy: init at 2.2
Date: Fri, 08 Mar 2019 16:57:23 +0000
Message-ID: <57057.rc263851020@nixpkgs.nixlore.dev>
In-Reply-To: <57057.rc263849499@nixpkgs.nixlore.dev>
References: <57057@nixpkgs.nixlore.dev> <57057.rc263849499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57057#discussion_r263851020
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xteddy/default.nix b/pkgs/applications/misc/xteddy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postFixup = ''
> +    # this is needed, because xteddy expects images to reside
> +    # in the current working directory
> +    wrapProgram $out/bin/xteddy --run "cd $out/share/images/"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "cuddly teddy bear for your X desktop";

Ah good to know!
