From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Wed, 29 May 2019 20:20:20 +0000
Message-ID: <62213.rc288750633@nixpkgs.nixlore.dev>
In-Reply-To: <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288750633
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ glib systemd ] ++
> +                stdenv.lib.optionals (glibc != null) [ glibc glibc.static ];
> +
> +  makeFlags = [ "LDFLAGS=${ldflags}" ];
> +
> +  installPhase = "install -Dm755 bin/${project} $out/bin/${project}${flavor}";
> +
> +  meta = with import <nixpkgs/lib>; {

Use `with stdenv.lib` here instead. Usage of `<nixpkgs>` within the upstream `pkgs` subsystem is (or should be!) more or less banned outside of extremely specific cases, because it means the derivation now has an impure input, namely whatever your `NIX_PATH` or default `nixpkgs` channel is set to at evaluation time. In other words, this is using a potentially completely different `nixpkgs` version than the one that is used to define the package itself.
```suggestion
  meta = with stdenv.lib; {
```
