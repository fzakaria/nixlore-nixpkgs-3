From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:56:23 +0000
Message-ID: <72714.rc341858807@nixpkgs.nixlore.dev>
In-Reply-To: <72714.rc341856144@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.rc341856144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341858807
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  srcs = [ src config ];
> +
> +  dontConfigure=true;
> +  buildInputs = [ coreutils flex bison libelf bc hostname perl];
> +  
> +  unpackPhase = ''
> +    array=($srcs)

BTW: I see lot's of heuristics in the builder script. The unpackPhase, as mentioned tries to unpack several sources, but expects only one sourceDir. With the same logic, the unpackPhase could just ignore sources that do not have a known extension and pass them as they are to the next phase. Maybe I should create an issue for this. Or am I missing something? I would love to understand better this, as the documentation is bit poor in this sense. (about semantics, intentions etc.)
