From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 13:56:10 +0000
Message-ID: <31478.rc150240359@nixpkgs.nixlore.dev>
In-Reply-To: <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150240359
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +        continue
> +      fi
> +
> +      wrapProgram $p --set JAVA_HOME ${jre}
> +    done    
> +  '';
> +
> +  meta = {

Just a note: you can skip `stdenv.lib` inside `meta` if you add `with stdenv.lib;` to the attribute set:

```
meta = with stdenv.lib; {
  license = licenses.bsd3;
  platforms = platforms.all;
};
```
