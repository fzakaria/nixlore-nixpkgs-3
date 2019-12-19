From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 23:46:37 +0000
Message-ID: <76056.rc360172420@nixpkgs.nixlore.dev>
In-Reply-To: <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360172420
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -94,19 +94,35 @@ in mkDerivation {
> [...]
> +    # ^^ unfortunately, breaks run arg into multiple array elements, due to
> +    # some bad array propagation. We'll do that in bash below
>    ];
>  
> +  postFixup = ''
> +    # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
> +    # everybody runs Zoom only after cd to Zoom package directory? Anyway, :facepalm:
> +    qtWrapperArgs+=( --run "cd ${builtins.placeholder "out"}/share/zoom-us" )

```suggestion
    qtWrapperArgs+=( --run "cd ${placeholder "out"}/share/zoom-us" )
```

I don't think you even need to use that attrpath in **nixpkgs** for that function.
