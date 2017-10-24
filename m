From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-desktop: init at 0.2.0
Date: Tue, 24 Oct 2017 01:12:58 +0000
Message-ID: <30747.rc146432949@nixpkgs.nixlore.dev>
In-Reply-To: <30747.patch.f832665e10bd@nixpkgs.nixlore.dev>
References: <30747@nixpkgs.nixlore.dev> <30747.patch.f832665e10bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30747#discussion_r146432949
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/notify-desktop/default.nix b/pkgs/tools/misc/notify-desktop/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "9863919fb4ce7820810ac14a09a46ee73c3d56cc";
> +    sha256 = "1brcvl2fx0yzxj9mc8hzfl32zdka1f1bxpzsclcsjplyakyinr1a";
> +  };
> +
> +  buildInputs = [ dbus pkgconfig ];
> +
> +  installPhase = ''mkdir -p $out/bin
> +  install -m 755 bin/notify-desktop $out/bin/notify-desktop'';

With `''` strings, please format as follows:

```
installPhase = ''
  foo
  bar
  baz
'';
```
