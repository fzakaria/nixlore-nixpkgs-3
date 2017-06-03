From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 10:19:00 +0000
Message-ID: <26321.rc119984014@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119984014
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -96,4 +96,68 @@ overridden and/or new packages.</para>
> [...]
> +in newpkgs
> +</programlisting>
> +
> +<para>
> +If you want to install a package from this new set, do this:
> +
> +<programlisting>
> +nix-build nixcloud-pkgs.nix -A nixcloud-backend

Once you created the overlays, as I mentioned in the previous comment and installed it, then you should be able to install the package like this:
```shell
$ nix-build -A nixcloud-backend
```
Note, that overlays are extending Nixpkgs by the fact that Nixpkgs import the overlays, not the opposite.  Nixpkgs is made visible in your overlay code, by the mean of `self` and `super`, and thus should not be imported with `import <nixpkgs> {}` expression, which can be incorrect, as someone might be using `nixpkgs` in a cross compilation environment for example.
