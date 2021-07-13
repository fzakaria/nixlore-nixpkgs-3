From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Tue, 13 Jul 2021 12:03:14 +0000
Message-ID: <13653.c879028538@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-879028538
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xpe https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/java.nix

The easiest way I know of to find where an option is defined is to look at `man configuration.nix` or search the [online documentation](https://search.nixos.org/options?channel=21.05&show=programs.java.enable&from=0&size=50&sort=relevance&query=programs.java.enable), though I also often have success with `ripgrep`.

Finding the source of `${cfg.package}/nix-support/setup-hook` is a bit harder...

The above file has
```
package = mkOption {
        default = pkgs.jdk;
```
so I looked up `pkgs/top-level/all-packages.nix` and chased the definitions to `../development/compilers/openjdk/16.nix`, which writes it as
```
      mkdir -p $out/nix-support
      cat <<EOF > $out/nix-support/setup-hook
      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out/lib/openjdk; fi
      EOF
```
So, it's still just setting the `$JAVA_HOME` environment variable... I seem to remember it being less convoluted last time I looked, but looking at git history tells me I'm probably wrong.
