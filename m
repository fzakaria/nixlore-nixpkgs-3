From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 01:05:29 +0000
Message-ID: <22770.rc100939162@nixpkgs.nixlore.dev>
In-Reply-To: <22770.rc100939070@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.rc100939070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100939162
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      librefines_gui.so \
> +      librefines_licensing.so  \
> +      libboost_date_time.so.1.60.0 \
> +      libboost_filesystem.so.1.60.0 \
> +      libboost_iostreams.so.1.60.0 \
> +      libboost_program_options.so.1.60.0 \
> +      libboost_serialization.so.1.60.0 \
> +      libboost_system.so.1.60.0

No, because you get symbol lookup errors in the `fdr` binaries - don't have the source for these so can't recompile it. That is, symbol lookup explicitly referencing boost stuff.
