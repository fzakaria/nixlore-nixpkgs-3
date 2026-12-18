From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Fri, 18 Dec 2026 19:34:13 +0000
Message-ID: <604323.rc4982364824@nixpkgs.nixlore.dev>
In-Reply-To: <604323.patch.b4aa0572b302@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev> <604323.patch.b4aa0572b302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#discussion_r4982364824
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218193413.YE239OwEVdtX3GAelNITB7bSpTW86RHlhJjiTGr6XxU@z>

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -3,42 +3,55 @@
> [...]
>    src = fetchFromCodeberg {
>      owner = "kubkon";
>      repo = "bold";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-9qq0RIeplv/Y/6ilr6Nv+DAT8xx3e2SoDugCckxXw+M=";
> +    rev = "ec7fd579c1c92a49cd1bd94da9081e9b8b24e2f4";
> +    hash = "sha256-PJtWK2xHdrVHcW/KFlDIu+7SMNLee1cx8XoVg9TmQzo=";
> +    postFetch = ''

instead of slotting this into `postFetch`, how about we do something like this instead?
```nix
  src = fetchFromCodeberg {
    owner = "kubkon";
    repo = "bold";
    rev = "ec7fd579c1c92a49cd1bd94da9081e9b8b24e2f4";
    hash = "sha256-Zjv+XFwzV6BPKk8M7KUXqgTfltf24qsLBplq3pRvFeg=";
  };

  patches = [
    ./zig-0.15.patch
    ./nix-tests.patch
  ];

  postPatch = ''
    substituteInPlace src/*.zig src/dyld_info/*.zig test/*.zig \
      --replace-quiet "std.ArrayList(" "std.array_list.Managed("
    substituteInPlace src/Options.zig \
      --replace-fail "bold 0.2.0" "bold ${finalAttrs.version}"
  '';
```
that's a bit closer to our standard nixpkgs practices and lets us cook up less ourselves.

(also switched from `sed` to `substituteInPlace` since we can escape less messily, and we can also nicely take advantage of the fact that they can work on multiple files instead of looping over. but that's mostly just stylistic preference, feel free to go with your approach.)
