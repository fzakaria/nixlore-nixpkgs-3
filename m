From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Mon, 10 Jul 2017 08:50:45 +0000
Message-ID: <27006.rc126365355@nixpkgs.nixlore.dev>
In-Reply-To: <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r126365355
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    bison
> +  ] ++ lib.optional includeGUI [
> +    python27Packages.wrapPython
> +  ];
> +
> +  patchPhase = ''
> +    # Since we're not in a git dir, the normal command this project uses to create this file wouldn't work
> +    printf "%s\n" "#define TAGVERSION \"${version}\"" >> src/version.h

You are still appending (>>) instead of writing (>) to src/version.h.
