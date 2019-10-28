From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbacktrace: init at 2018-06-05
Date: Mon, 28 Oct 2019 13:37:01 +0000
Message-ID: <72161.rc339565075@nixpkgs.nixlore.dev>
In-Reply-To: <72161.rc339531808@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev> <72161.rc339531808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161#discussion_r339565075
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ];
> +  passthru.static = callPackage ./. { enableStatic = true; enableShared = false; };
> +  meta = with stdenv.lib; {
> +    description = "A C library that may be linked into a C/C++ program to produce symbolic backtraces";
> +    homepage = https://github.com/ianlancetaylor/libbacktrace;
> +    author = "Ian Lance Taylor <iant@golang.org>";
> +    maintainers = with maintainers; [ twey ];
> +    license = with licenses; [ nonfree ];

I'm actually not sure.  It looks *very similar* but has slight wording differences.  E.G. where BSD-3 [says](https://opensource.org/licenses/BSD-3-Clause)
>3. Neither the name of the copyright holder nor the names of its contributors may be used to endorse or promote products derived from this software without specific prior written permission.

`libbacktrace` instead [has it](https://github.com/ianlancetaylor/libbacktrace/blob/master/LICENSE)
```
#     (3) The name of the author may not be used to
#     endorse or promote products derived from this software without
#     specific prior written permission.
```

And `libbacktrace` never explicitly says that it uses BSD-3, though the GCC source, which vendors it, says:
>The libbacktrace library is provided under a BSD license. See the source files for the exact license text.

… and the text to which it refers seems identical to the contents of this file.
