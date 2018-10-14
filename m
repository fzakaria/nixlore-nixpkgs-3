From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omegat: init at 4.1.5.2
Date: Sun, 14 Oct 2018 20:46:10 +0000
Message-ID: <47559.rc225008143@nixpkgs.nixlore.dev>
In-Reply-To: <47559.patch.983563105004@nixpkgs.nixlore.dev>
References: <47559@nixpkgs.nixlore.dev> <47559.patch.983563105004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47559#discussion_r225008143
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omegat.nix b/pkgs/applications/misc/omegat.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r lib docs images plugins scripts *.txt *.html OmegaT.jar $out/
> +
> +    cat > $out/bin/omegat <<EOF
> +    #! $SHELL -e
> +    CLASSPATH="$out/lib"
> +    exec ${jdk}/bin/java -jar -Xmx1024M $out/OmegaT.jar \"\$@\"

Oh sorry, my mistake, it only needs `"\$@"` to be escaped properly, the `"` escaping is taken care of by the heredoc
