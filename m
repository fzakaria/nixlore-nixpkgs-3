From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] michabo: init at 0.1
Date: Thu, 01 Aug 2019 11:18:45 +0000
Message-ID: <63330.rc309645867@nixpkgs.nixlore.dev>
In-Reply-To: <63330.patch.0b1d671667cc@nixpkgs.nixlore.dev>
References: <63330@nixpkgs.nixlore.dev> <63330.patch.0b1d671667cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63330#discussion_r309645867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    qmake
> +  ];
> +  buildInputs = [
> +    qtbase
> +    qtwebsockets
> +  ];
> +
> +  configurePhase = "qmake michabo.pro DESTDIR=$out/bin";

What about using

```nix
  qmakeFlags = [ "michabo.pro" "DESTDIR=${placeholder "out"}/bin" ];
```

Though it looks like the shipped `.pro` file is incorrect, as it ~~ignores the `PREFIX` set in the [setup hook](https://github.com/NixOS/nixpkgs/blob/a4860c9cb2407db392615399fda54eaca7a8c71c/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh#L4).~~ installs the program during build?
