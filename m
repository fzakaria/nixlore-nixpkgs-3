From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Wed, 08 May 2019 10:58:01 +0000
Message-ID: <60887.rc282015791@nixpkgs.nixlore.dev>
In-Reply-To: <60887.rc280967876@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.rc280967876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r282015791
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = https://github.com/fluent/fluent-bit;
> +    sha256 = "0rmdbrhhrim80d0hwbz56d5f8rypm6h62ks3xnr0b4w987w10653";
> +    rev = "8cc3a1887c3fcd6dd95a4a475fb213a0e399c222";
> +  };
> +  name = "fluentbit";
> +  version = "1.0.6";
> +  buildInputs = [ cmake ];
> +  builder = ./builder.sh;

The package does not trivially build with the default builder. However, there are two problems with this approach:

1. `$out/bin` is filled with programs that do not belong in the package (`xxd-c`, `hello_world`, `onigmo-config`, etc.) while `$out/{include,lib}` is missing.

2. Builders do not compose and as such should generally be used as a last resort.

In this case, upstream assumed impure FHS location of systemd unit directory, which causes an error during `installPhase`. Fixing that in `postPatch` phase will suffice:

```
  postPatch = ''
    substituteInPlace src/CMakeLists.txt \
      --replace /lib/systemd $out/lib/systemd
  '';
```
