From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Mon, 11 Nov 2019 08:25:43 +0000
Message-ID: <60182.rc344599848@nixpkgs.nixlore.dev>
In-Reply-To: <60182.patch.2bf8cccc0d88@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.patch.2bf8cccc0d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r344599848
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip-search/default.nix b/pkgs/tools/text/grip-search/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +
> +  buildInputs = [ boost ];
> +
> +  patchPhase = ''
> +    sed -i -e 's/"CUSTOM-BUILD"/${version}/' src/general/config.h

```suggestion
    substituteInPlace src/general/config.h --replace "CUSTOM-BUILD" "${version}"
```

This gives a warning, if the search string is not found.
