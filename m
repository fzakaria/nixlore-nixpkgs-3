From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Tue, 05 Sep 2023 15:42:08 +0000
Message-ID: <38632.rc1316085264@nixpkgs.nixlore.dev>
In-Reply-To: <38632.patch.409e07cd0c6d@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev> <38632.patch.409e07cd0c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#discussion_r1316085264
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
> @@ -1,45 +1,112 @@
> [...]
> +    unset -v flag
> +
> +    # Collect lib dirs of current outputs
> +    local outputsDllPath=""
>      local outName
>      for outName in $outputs; do
> -        addToSearchPath DLLPATH "${!outName}/bin"
> +        addToSearchPath outputsDllPath "${!outName}/lib64"

the new PR does not check lib64
