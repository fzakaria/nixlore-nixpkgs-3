From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] starship: 0.26.5 -> 0.27.0
Date: Wed, 04 Dec 2019 00:54:27 +0000
Message-ID: <74923.rc353501055@nixpkgs.nixlore.dev>
In-Reply-To: <74923.patch.069058683f8c@nixpkgs.nixlore.dev>
References: <74923@nixpkgs.nixlore.dev> <74923.patch.069058683f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74923#discussion_r353501055
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -1,26 +1,35 @@
> [...]
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-fhs-paths-in-tests.patch;
> +      inherit coreutils;
> +    })
> +  ];

alternative, as coreutil should be present:
```
  postPatch = ''
    substituteInPlace src/utils.rs \
      --replace "/bin/echo" "echo"
  '';
```

then you can remove the patch
