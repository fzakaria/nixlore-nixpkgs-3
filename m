From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Wed, 26 Dec 2018 22:53:50 +0000
Message-ID: <51721.rc244058444@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.23e14da330e0@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.23e14da330e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244058444
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
> @@ -0,0 +1,12 @@
> +{ buildEnv, gawk, makeWrapper, extensions ? []}:
> +buildEnv rec {
> +    name = "${gawk.name}-with-extensions";
> +    paths = [ gawk ] ++ extensions;
> +    pathsToLink = [ "/bin" "/etc" "/include" "/lib" "/libexec" "/share" ];
> +    buildInputs = [ makeWrapper ];
> +    postBuild = ''
> +      cp $out/lib/gawk/* $out/lib/.

Why this is needed? Why not symlink?
