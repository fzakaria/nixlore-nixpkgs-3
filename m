From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droopy: init at 20160830
Date: Fri, 10 Feb 2017 18:35:52 +0000
Message-ID: <22499.rc100596015@nixpkgs.nixlore.dev>
In-Reply-To: <22499.patch.baa7bc91ac43@nixpkgs.nixlore.dev>
References: <22499@nixpkgs.nixlore.dev> <22499.patch.baa7bc91ac43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22499#discussion_r100596015
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "Droopy";
> +    rev = "7a9c7bc46c4ff8b743755be86a9b29bd1a8ba1d9";
> +    sha256 = "03i1arwyj9qpfyyvccl21lbpz3rnnp1hsadvc0b23nh1z2ng9sff";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  installPhase = ''

What about just:

```sh
install -vD -m 0644 man/droopy.1 "$out/share/man/man1/droopy.1"
install -vD droopy "$out/bin/droopy"
```

It's much more concise and also doesn't copy files to the wrong directories (like the wrong dir for the manpage) and cause artifacts (like "$out/droopy").
