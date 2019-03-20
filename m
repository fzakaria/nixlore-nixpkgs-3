From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:51:24 +0000
Message-ID: <57927.rc267347287@nixpkgs.nixlore.dev>
In-Reply-To: <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267347287
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    PURS="$out/bin/purs"
> +
> +    install -D -m555 -T purs $PURS
> +    ${patchelf libPath}
> +
> +    mkdir -p $out/etc/bash_completion.d/
> +    $PURS --bash-completion-script $PURS > $out/etc/bash_completion.d/purs-completion.bash
> +  '';

GitHub ate my comment! Man! Oh well, here we go again :D

This will need a `meta` attribute, like this:

```suggestion
  '';
  meta = with stdenv.lib; {
    description = "A strongly-typed functional programming language that compiles to JavaScript";
    homepage = http://www.purescript.org/;
    license = licenses.bsd3;
    maintainers = [ maintainers.justinwoo ];
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
  };
```

For this, we'll also need you to add yourself to the maintainer list in a separate commit: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix. Since  you're on GitHub, definitely fill in the `github` attribute, but since you didn't sign your commits with GPG skip the `keys` attribute:

```
  justinwoo = {
    email = "moomoowoo@gmail.com";
    name = "Justin Woo";
    github = "justinwoo";
  };
```
