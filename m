From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Wed, 10 Jul 2019 02:13:05 +0000
Message-ID: <64453.rc301861679@nixpkgs.nixlore.dev>
In-Reply-To: <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301861679
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Martchus/cpp-utilities";
> +    description = "Common C++ classes and routines used by @Martchus' applications featuring argument parser, IO and conversion utilities";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ doronbehar ];
> +    platforms   = platforms.all;

the repository has a unicode filename [`testfiles/täst.txt`](https://github.com/Martchus/cpp-utilities/blob/81a3d4fa9477ea7681b9c8e6ddd87b5f5dc996c9/testfiles/t%C3%A4st.txt), which causes the source the src have a different hash on darwin HFS+ filesystem, because unicode normalization.

If you are not interested on darwin, you can only specify linux for now:
```suggestion
    platforms = platforms.linux;
```
but if you are interested in darwin you can add [`extraPostFetch` to fetchFromGitHub](https://github.com/nixos/nixpkgs/blob/def7d562e01430ab48f4ab84a6363bfdbe6e584a/pkgs/applications/version-management/gitea/default.nix#L20) to remove the offending file.

Besides that, LGTM. Also, please squash the commits
