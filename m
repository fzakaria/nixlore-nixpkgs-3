From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Thu, 10 Oct 2019 00:04:12 +0000
Message-ID: <70282.rc333282935@nixpkgs.nixlore.dev>
In-Reply-To: <70282.rc333035656@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev> <70282.rc333035656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#discussion_r333282935
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/spring-boot/default.nix b/pkgs/development/tools/spring-boot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rm -r shell-completion
> +    cp -r . $out
> +    wrapProgram $out/bin/spring \
> +      --prefix JAVA_HOME : ${jdk}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''

Thanks for pointing out the manual.
