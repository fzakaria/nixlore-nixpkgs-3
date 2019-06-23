From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Sun, 23 Jun 2019 21:59:21 +0000
Message-ID: <63690.rc296499803@nixpkgs.nixlore.dev>
In-Reply-To: <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296499803
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +    unzip
> +    wget
> +  ] ++ stdenv.lib.optionals enableFFmpeg   [ ffmpeg ];
> +
> +  patchPhase = ''
> +    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh  \) ); do
> +      substituteInPlace "$file" \
> +        --replace "/bin/bash" "${bashInteractive}/bin/bash"

```suggestion
        --replace "/bin/bash" "${stdenv.shell}"
```
