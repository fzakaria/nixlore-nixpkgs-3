From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Wed, 09 Oct 2019 14:10:34 +0000
Message-ID: <70282.rc333035656@nixpkgs.nixlore.dev>
In-Reply-To: <70282.patch.32113451b7ae@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev> <70282.patch.32113451b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#discussion_r333035656
X-GitHub-Login: c0bw3b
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

The description might be shorter. From [the manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes):

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
