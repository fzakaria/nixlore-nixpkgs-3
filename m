From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Fri, 26 Apr 2019 14:50:59 +0000
Message-ID: <59963.rc278982724@nixpkgs.nixlore.dev>
In-Reply-To: <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r278982724
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +
> +  meta = {
> +    description = "Portable ANSI style Forth written in ANSI C";
> +    homepage = http://www.softsynth.com/pforth/;
> +    license = stdenv.lib.licenses.publicDomain;
> +    platforms = stdenv.lib.platforms.all;

since we are building the pforth `build/unix/` directory, we should restrict it to unix:
```suggestion
    platforms = stdenv.lib.platforms.unix;
```
