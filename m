From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Sun, 19 Jan 2020 14:42:25 +0000
Message-ID: <77877.rc368299173@nixpkgs.nixlore.dev>
In-Reply-To: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r368299173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "rime";
> +    repo = "ibus-rime";
> +    rev = version;
> +    sha256 = "0zbajz7i18vrqwdyclzywvsjg6qzaih64jhi3pkxp7mbw8jc5vhy";
> +  };
> +
> +  # FIXME: Replace brise (deprecated) with rime/plum
> +  buildInputs = [ pkgconfig cmake librime ibus libnotify brise ];

```suggestion
  nativeBuildInputs = [
    pkgconfig
    cmake
  ];

  buildInputs = [
    librime
    ibus
    libnotify
    brise
  ];
```
