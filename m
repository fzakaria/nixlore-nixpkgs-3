From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squeezelite updates and refactor
Date: Mon, 07 Oct 2019 15:29:24 +0000
Message-ID: <70637.rc332086481@nixpkgs.nixlore.dev>
In-Reply-To: <70637.patch.15d92e5d117d@nixpkgs.nixlore.dev>
References: <70637@nixpkgs.nixlore.dev> <70637.patch.15d92e5d117d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70637#discussion_r332086481
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -1,19 +1,61 @@
> [...]
>    enableParallelBuilding = true;
> 
> +  postPatch = ''
> +    substituteInPlace opus.c \
> +      --replace "<opusfile.h>" "<opus/opusfile.h>"
> +  '';
> +
> +  buildPhase = ''

I would just make this a prebuild phase
```suggestion
  buildPhase = ''
    export OPTS="${concatStringsSep " " opts}"
  '';
```

and remove the rest of the the build phase
