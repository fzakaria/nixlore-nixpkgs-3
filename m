From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions/update-8
Date: Mon, 25 May 2020 01:12:48 +0000
Message-ID: <88843.rc429696753@nixpkgs.nixlore.dev>
In-Reply-To: <88843.patch.d4f8809a3f42@nixpkgs.nixlore.dev>
References: <88843@nixpkgs.nixlore.dev> <88843.patch.d4f8809a3f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88843#discussion_r429696753
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -37,19 +38,26 @@ let
>        sha256 = languageServerSha256;
>      };
>    };
> +
> +  libcMusl = runCommand "libc-musl-x86_64" {} ''
> +    mkdir -p $out/lib
> +    cp -pdv ${musl}/lib/libc.so $out/lib/libc.musl-x86_64.so.1
> +    ln -s $out/lib/libc.musl-x86_64.so.1 $out/lib/libc.musl-x86_64.so

Should this go into the `musl` derivation?
